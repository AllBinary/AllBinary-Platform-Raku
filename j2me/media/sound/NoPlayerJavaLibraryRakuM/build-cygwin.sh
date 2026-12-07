#!/usr/bin/env bash

# Builds a Raku module tree from the generated Raku compunits (.rakumod, one per Java file) and checks it with jcheck.raku
# of the runtime: every compunit of the project loads (Rakudo compiles it with the superclass and roles it needs), every
# class it refers to is declared, every method, static and field it uses is declared somewhere, and every class of the
# project initializes (Java static initializers).
# Same arguments as the Perl build (the Raku poms are copies of the Perl poms):
#   build-cygwin.sh sourceDir libDir dependencyLibDir raku failOnError dependencyDir... runtimeDir
# The dependency directories are the source directories of the dependency closure (farthest first), the unpacked
# META-INF/raku/lib of the dependency jars, and the runtime J2SEForRakuLibraryRakuM last (later copies win).
# The check runs in a short folder under TMPDIR (Windows paths over 260 characters), where Rakudo writes its .precomp.

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
lib_dir="$(cygpath -u "$2")"
dependency_lib_dir="$(cygpath -u "$3")"
raku="$(cygpath -u "$4")"
fail_on_error="$5"
shift 5

rm -rf "$lib_dir" "$dependency_lib_dir"
mkdir -p "$lib_dir" "$dependency_lib_dir"

copy_modules() {
    local input_dir="$1"
    local output_dir="$2"
    # Stream the tree once. Forking mkdir and cp for each module takes minutes on Windows.
    (cd "$input_dir" && find . -type f \( -name '*.rakumod' -o -name '*.raku' \) -not -path '*/.precomp/*' -print0 |
        tar --null -T - -cf -) | tar -xf - -C "$output_dir"
}

jcheck=
for dependency_dir in "$@"; do
    dependency_dir="$(cygpath -u "$dependency_dir")"
    if [ -d "$dependency_dir" ]; then
        copy_modules "$dependency_dir" "$dependency_lib_dir"
        [ -f "$dependency_dir/jcheck/jcheck.raku" ] && jcheck="$dependency_dir/jcheck/jcheck.raku"
    else
        echo "Warning: Raku dependency source directory does not exist: $dependency_dir" >&2
    fi
done

if [ -d "$source_dir" ]; then
    copy_modules "$source_dir" "$lib_dir"
fi

project_count="$(find "$lib_dir" -type f -name '*.rakumod' | wc -l)"
if [ "$project_count" -eq 0 ]; then
    echo "Raku compunits checked: 0 (no converted code)"
    exit 0
fi
if [ -z "$jcheck" ]; then
    echo "Raku build failure: the runtime jcheck/jcheck.raku was not given (raku.runtime.directory)" >&2
    exit 1
fi

check_parent="${TMPDIR:-/tmp}"
check_dir="$(mktemp -d "$check_parent/rk.XXXXXXXX")" || exit 1
cleanup_check_dir() {
    if [[ -n "$check_dir" && "$check_dir" == "$check_parent"/rk.* ]]; then
        rm -rf -- "$check_dir"
    fi
}
trap cleanup_check_dir EXIT
mkdir -p "$check_dir/lib" "$check_dir/project"
copy_modules "$dependency_lib_dir" "$check_dir/lib"
copy_modules "$lib_dir" "$check_dir/lib"
copy_modules "$lib_dir" "$check_dir/project"

# MoarVM 2022.07 JIT segfaults (exit 139, no message) on libraries of more than a few hundred compunits
export MVM_JIT_DISABLE=1

output="$check_dir/jcheck.out"
# jcheck compiles every compunit in its own process (a repository without precompilation)
"$raku" "$(cygpath -m "$jcheck")" "$(cygpath -m "$check_dir/lib")" "$(cygpath -m "$check_dir/project")" < /dev/null > "$output" 2>&1
status=$?
cat "$output"
if [ "$status" -eq 0 ] && ! grep -q '^Raku static initializers run: ' "$output"; then
    echo "Raku build failure: jcheck ended without the static initializer count line" >&2
    status=1
fi

echo "Raku compunits checked: $project_count"
if [ "$status" -ne 0 ]; then
    echo "Raku build failures: jcheck exit $status" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
fi
exit 0

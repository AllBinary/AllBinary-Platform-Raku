# Generated Code Do Not Modify
# package org.allbinary.java.runtime.process.git
use v6.d;
need JR;
need java::lang::Object;
my $jci_GitProcessHelper;
my $jsf_GitProcessHelper__instance = Any;

class org::allbinary::java::runtime::process::git::GitProcessHelper is java::lang::Object {
    has $.jf_trackedStrings is rw = Any;

    submethod TWEAK() { $jci_GitProcessHelper or org::allbinary::java::runtime::process::git::GitProcessHelper.jclinit; }

    method jclinit() {
        return if $jci_GitProcessHelper;
        $jci_GitProcessHelper = True;
        $jsf_GitProcessHelper__instance = JR.c('org::allbinary::java::runtime::process::git::GitProcessHelper').new.jinit_GitProcessHelper_0();
    }
    method jsget_instance() is rw { $jci_GitProcessHelper or org::allbinary::java::runtime::process::git::GitProcessHelper.jclinit; $jsf_GitProcessHelper__instance }

    method initFields_GitProcessHelper() {
        $!jf_trackedStrings = JR.c('org::allbinary::logic::io::file::directory::TrackedStrings').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_GitProcessHelper or org::allbinary::java::runtime::process::git::GitProcessHelper.jclinit;
        return $jsf_GitProcessHelper__instance;
    }
    method jinit_GitProcessHelper_0() {
        self.jinit_Object_0();
        self.initFields_GitProcessHelper();
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $THIS_IS_SLOW = 'This is slow consider path exclusion instead';
        $logUtil.putF_3($THIS_IS_SLOW, self, $commonStrings.jf_CONSTRUCTOR);
        self;
    }
    method trackedFiles_2($rootAsString is copy, $pathspec is copy) {
        return self.trackedFiles_3($rootAsString, $pathspec, '.java');
    }
    method trackedFiles_3($rootAsString is copy, $pathspec is copy, $suffix is copy) {
        my $process = JR.c('org::allbinary::java::runtime::process::git::ProcessBuilder').new.jinit_ProcessBuilder_7($!jf_trackedStrings.jf_GIT_COMMAND, $!jf_trackedStrings.jf_CHANGE_DIRECTORY_OPTION, $rootAsString, $!jf_trackedStrings.jf_LIST_FILES_COMMAND, $!jf_trackedStrings.jf_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, $!jf_trackedStrings.jf_PATHSPEC_SEPARATOR, $pathspec).redirectError_1(JR.c('org::allbinary::java::runtime::process::git::ProcessBuilder').jsget_Redirect.jf_INHERIT).start_0();
        my $output = $process.getInputStream_0().readAllBytes_0();
        my $exitCode = $process.waitFor_0();
        if (($exitCode != 0)) {
            JR.throw(JR.c('java::lang::IllegalStateException').new.jinit_IllegalStateException_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('git ls-files failed for ').append_1($rootAsString).append_1(' with exit code ').appendint_1($exitCode).toString_0()));
        }
        my $files = JR.c('java::util::ArrayList').new.jinit_ArrayList_0();
        my $start = 0;
        my $relativePath = Any;
        {
            my $index = 0;
            loop (; ($index < $output.elems); JR.inc('INT', $index, 1)) {
            if (($output[$index] == 0)) {
                $relativePath = JR.newString($output, $start, JR.i32($index - $start), JR.c('java::nio::charset::StandardCharsets').jsget_UTF_8);
                if ($relativePath.endsWith_1($suffix)) {
                    $files.add_1($relativePath);
                }
                $start = JR.i32($index + 1);
            }
        }
        }
        return $files;
    }
    method isTracked_1($file is copy) {
        {
            my $nativeFile = JR.c('org::allbinary::logic::io::file::AbFileNativeUtil').get_1($file);
            my $parentFile = $nativeFile.getParentFile_0();
            my $process = JR.c('org::allbinary::java::runtime::process::git::ProcessBuilder').new.jinit_ProcessBuilder_7($!jf_trackedStrings.jf_GIT_COMMAND, $!jf_trackedStrings.jf_CHANGE_DIRECTORY_OPTION, $parentFile.getPath_0(), $!jf_trackedStrings.jf_LIST_FILES_COMMAND, $!jf_trackedStrings.jf_ERROR_UNMATCH_OPTION, $!jf_trackedStrings.jf_PATHSPEC_SEPARATOR, $nativeFile.getName_0()).redirectErrorStream_1(True).start_0();
            $process.getInputStream_0().readAllBytes_0();
            return (JR.same($process.waitFor_0(), 0));
            CATCH { default {
                my $jcaughtN78885 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78885, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78885;
            return False;
                } else {
                    JR.throw($jcaughtN78885);
                }
            } }
        }
    }
}


JR.register('org::allbinary::java::runtime::process::git::GitProcessHelper', org::allbinary::java::runtime::process::git::GitProcessHelper);


# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileListFetcher;
my $jsf_FileListFetcher__instance = Any;

class org::allbinary::logic::io::file::FileListFetcher is java::lang::Object {
    has $.jf_subDirectory is rw = Any;

    submethod TWEAK() { $jci_FileListFetcher or org::allbinary::logic::io::file::FileListFetcher.jclinit; }

    method jclinit() {
        return if $jci_FileListFetcher;
        $jci_FileListFetcher = True;
        $jsf_FileListFetcher__instance = JR.c('org::allbinary::logic::io::file::FileListFetcher').new.jinit_FileListFetcher_0();
    }
    method jsget_instance() is rw { $jci_FileListFetcher or org::allbinary::logic::io::file::FileListFetcher.jclinit; $jsf_FileListFetcher__instance }

    method initFields_FileListFetcher() {
        $!jf_subDirectory = JR.c('org::allbinary::logic::io::file::directory::SubDirectory').getInstance_0();
        self;
    }

    method jinit_FileListFetcher_0() {
        self.jinit_Object_0();
        self.initFields_FileListFetcher();
        self;
    }
    method getInstance_0() {
        $jci_FileListFetcher or org::allbinary::logic::io::file::FileListFetcher.jclinit;
        return $jsf_FileListFetcher__instance;
    }
    method getFiles_1($path is copy) {
        {
            my $files = $!jf_subDirectory.search_1(JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($path));
            return $files;
            CATCH { default {
                my $jcaughtN68931 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68931, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68931;
            $e.printStackTrace_0();
            JR.c('java::lang::System').jsget_out.println_1((JR.s((JR.s((JR.s('Error: ') ~ JR.str($e))) ~ JR.s("\nMsg: "))) ~ JR.s($e.getMessage_0())));
                } else {
                    JR.throw($jcaughtN68931);
                }
            } }
        }
        return Any;
    }
    multi method getFiles_2($path is copy where { !.defined || $_ ~~ Str }, $includeExtensions is copy where { !.defined || $_ ~~ Positional }) {
        {
            my $includeExtensionBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $size = $includeExtensions.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $includeExtensionBasicArrayList.add_1($includeExtensions[$index]);
            }
            }
            my $visitorFileFilter = JR.c('org::allbinary::logic::io::file::filter::VisitorFileFilter').new.jinit_VisitorFileFilter_1(JR.c('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor').new.jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1($includeExtensionBasicArrayList));
            my $files = $!jf_subDirectory.search_2($visitorFileFilter, JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($path));
            return $files;
            CATCH { default {
                my $jcaughtN69223 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69223, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69223;
            $e.printStackTrace_0();
            JR.c('java::lang::System').jsget_out.println_1((JR.s((JR.s((JR.s('Error: ') ~ JR.str($e))) ~ JR.s("\nMsg: "))) ~ JR.s($e.getMessage_0())));
                } else {
                    JR.throw($jcaughtN69223);
                }
            } }
        }
        return Any;
    }
    multi method getFiles_2($path is copy where { !.defined || $_ ~~ Str }, $includeExtension is copy where { !.defined || $_ ~~ Str }) {
        {
            my $includeExtensionBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $includeExtensionBasicArrayList.add_1($includeExtension);
            my $visitorFileFilter = JR.c('org::allbinary::logic::io::file::filter::VisitorFileFilter').new.jinit_VisitorFileFilter_1(JR.c('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor').new.jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1($includeExtensionBasicArrayList));
            my $files = $!jf_subDirectory.search_2($visitorFileFilter, JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($path));
            return $files;
            CATCH { default {
                my $jcaughtN69840 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69840, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69840;
            $e.printStackTrace_0();
            JR.c('java::lang::System').jsget_out.println_1((JR.s((JR.s((JR.s('Error: ') ~ JR.str($e))) ~ JR.s("\nMsg: "))) ~ JR.s($e.getMessage_0())));
                } else {
                    JR.throw($jcaughtN69840);
                }
            } }
        }
        return Any;
    }
    method getFiles_3($path is copy, $pathIncludes is copy, $includeExtension is copy) {
        {
            my $includeExtensionBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $includeExtensionBasicArrayList.add_1($includeExtension);
            my $visitorFileFilter = JR.c('org::allbinary::logic::io::file::filter::VisitorFileFilter').new.jinit_VisitorFileFilter_1(JR.c('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor').new.jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2($includeExtensionBasicArrayList, $pathIncludes));
            my $files = $!jf_subDirectory.search_2($visitorFileFilter, JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($path));
            return $files;
            CATCH { default {
                my $jcaughtN70320 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70320, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70320;
            $e.printStackTrace_0();
            JR.c('java::lang::System').jsget_out.println_1((JR.s((JR.s((JR.s('Error: ') ~ JR.str($e))) ~ JR.s("\nMsg: "))) ~ JR.s($e.getMessage_0())));
                } else {
                    JR.throw($jcaughtN70320);
                }
            } }
        }
        return Any;
    }
    multi method getTrackedFiles_2($path is copy where { !.defined || $_ ~~ Str }, $includeExtensions is copy where { !.defined || $_ ~~ Positional }) {
        {
            my $includeExtensionBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $size = $includeExtensions.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $includeExtensionBasicArrayList.add_1($includeExtensions[$index]);
            }
            }
            my $visitorFileFilter = JR.c('org::allbinary::logic::io::file::filter::VisitorFileFilter').new.jinit_VisitorFileFilter_1(JR.c('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor').new.jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1($includeExtensionBasicArrayList));
            my $files = $!jf_subDirectory.search_2($visitorFileFilter, JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($path));
            return $files;
            CATCH { default {
                my $jcaughtN70832 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70832, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70832;
            $e.printStackTrace_0();
            JR.c('java::lang::System').jsget_out.println_1((JR.s((JR.s((JR.s('Error: ') ~ JR.str($e))) ~ JR.s("\nMsg: "))) ~ JR.s($e.getMessage_0())));
                } else {
                    JR.throw($jcaughtN70832);
                }
            } }
        }
        return Any;
    }
    multi method getTrackedFiles_2($path is copy where { !.defined || $_ ~~ Str }, $includeExtension is copy where { !.defined || $_ ~~ Str }) {
        {
            my $includeExtensionBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $includeExtensionBasicArrayList.add_1($includeExtension);
            my $visitorFileFilter = JR.c('org::allbinary::logic::io::file::filter::VisitorFileFilter').new.jinit_VisitorFileFilter_1(JR.c('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor').new.jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1($includeExtensionBasicArrayList));
            my $files = $!jf_subDirectory.search_2($visitorFileFilter, JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($path));
            return $files;
            CATCH { default {
                my $jcaughtN71449 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71449, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71449;
            $e.printStackTrace_0();
            JR.c('java::lang::System').jsget_out.println_1((JR.s((JR.s((JR.s('Error: ') ~ JR.str($e))) ~ JR.s("\nMsg: "))) ~ JR.s($e.getMessage_0())));
                } else {
                    JR.throw($jcaughtN71449);
                }
            } }
        }
        return Any;
    }
    method getDirectories_1($path is copy) {
        {
            my $visitorFileFilter = JR.c('org::allbinary::logic::io::file::filter::VisitorFileFilter').new.jinit_VisitorFileFilter_1(JR.c('org::allbinary::logic::io::file::directory::DirectoryBooleanFileVisitor').new.jinit_DirectoryBooleanFileVisitor_0());
            my $files = $!jf_subDirectory.search_2($visitorFileFilter, JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($path));
            return $files;
            CATCH { default {
                my $jcaughtN71929 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71929, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71929;
            $e.printStackTrace_0();
            JR.c('java::lang::System').jsget_out.println_1((JR.s((JR.s((JR.s('Error: ') ~ JR.str($e))) ~ JR.s("\nMsg: "))) ~ JR.s($e.getMessage_0())));
                } else {
                    JR.throw($jcaughtN71929);
                }
            } }
        }
        return Any;
    }
}


JR.register('org::allbinary::logic::io::file::FileListFetcher', org::allbinary::logic::io::file::FileListFetcher);


# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileWrapperUtil;

class org::allbinary::logic::io::file::FileWrapperUtil is java::lang::Object {

    submethod TWEAK() { $jci_FileWrapperUtil or org::allbinary::logic::io::file::FileWrapperUtil.jclinit; }

    method jclinit() {
        return if $jci_FileWrapperUtil;
        $jci_FileWrapperUtil = True;
    }

    method initFields_FileWrapperUtil() {
        self;
    }

    method jinit_FileWrapperUtil_0() {
        self.jinit_Object_0();
        self.initFields_FileWrapperUtil();
        self;
    }
    method wrapFiles_1($files is copy) {
        $jci_FileWrapperUtil or org::allbinary::logic::io::file::FileWrapperUtil.jclinit;
        {
            my $abFileArray = JR.newArray($files.elems, Any);
            {
                my $index = JR.i32($files.elems - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                $abFileArray[$index] = JR.c('org::allbinary::logic::io::file::AbFile').new.jinit_AbFile_1($files[$index]);
            }
            }
            return $abFileArray;
            CATCH { default {
                my $jcaughtN67237 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67237, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67237;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putSE_4('Exception Wrapping Files', 'FileWrapperUtil', 'wrapFiles', $e);
            return JR.newArray(0, Any);
                } else {
                    JR.throw($jcaughtN67237);
                }
            } }
        }
    }
    method wrapFile_1($file is copy) {
        $jci_FileWrapperUtil or org::allbinary::logic::io::file::FileWrapperUtil.jclinit;
        {
            return JR.c('org::allbinary::logic::io::file::AbFile').new.jinit_AbFile_1($file);
            CATCH { default {
                my $jcaughtN67670 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67670, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67670;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putSE_4('Exception Wrapping File', 'FileWrapperUtil', 'wrapFile', $e);
            return JR.c('org::allbinary::logic::io::file::AbFile').jsget_NULL_FILE;
                } else {
                    JR.throw($jcaughtN67670);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::io::file::FileWrapperUtil', org::allbinary::logic::io::file::FileWrapperUtil);


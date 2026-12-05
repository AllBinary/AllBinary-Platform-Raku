# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileLockUtil;
my $jsf_FileLockUtil__instance = Any;

class org::allbinary::logic::io::file::FileLockUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_FileLockUtil or org::allbinary::logic::io::file::FileLockUtil.jclinit; }

    method jclinit() {
        return if $jci_FileLockUtil;
        $jci_FileLockUtil = True;
        $jsf_FileLockUtil__instance = JR.c('org::allbinary::logic::io::file::FileLockUtil').new.jinit_FileLockUtil_0();
    }
    method jsget_instance() is rw { $jci_FileLockUtil or org::allbinary::logic::io::file::FileLockUtil.jclinit; $jsf_FileLockUtil__instance }

    method initFields_FileLockUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_FileLockUtil or org::allbinary::logic::io::file::FileLockUtil.jclinit;
        return $jsf_FileLockUtil__instance;
    }
    method jinit_FileLockUtil_0() {
        self.jinit_Object_0();
        self.initFields_FileLockUtil();
        self;
    }
    method getAll_2($vector is copy, $isReturnOnFailure is copy) {
        my $fileLockVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $file = $vector.get_1($index);
            my $fileLock = self.getLock_1($file);
            if ((($fileLock).defined)) {
                $!jf_logUtil.putF_3((JR.s('File Lock Obtained: ') ~ JR.s($file.getAbsolutePath_0())), self, 'getAll');
                $fileLockVector.add_1($fileLock);
            } elsif ($isReturnOnFailure) {
                $!jf_logUtil.putF_3((JR.s('Total Locks Obtained: ') ~ JR.str($fileLockVector.size_0())), self, 'getAll');
                return $fileLockVector;
            }
        }
        }
        $!jf_logUtil.putF_3((JR.s('Total Locks Obtained: ') ~ JR.str($fileLockVector.size_0())), self, 'getAll');
        return $fileLockVector;
    }
    method getAllPossible_1($vector is copy) {
        return self.getAll_2($vector, False);
    }
    method getAllOrNone_1($vector is copy) {
        my $fileLockVector = self.getAll_2($vector, True);
        if (($vector.size_0() != $fileLockVector.size_0())) {
            return JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        } else {
            return $fileLockVector;
        }
    }
    multi method getLock_1($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        {
            LEAVE {; Nil; }
            return self.getLock_1(JR.c('org::allbinary::logic::io::AbFileOutputStream').createFromAbFileAppend_2($file, True));
            CATCH { default {
                my $jcaughtN70358 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70358, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70358;
            $!jf_logUtil.put_4('Exception returns null', self, 'getLock', $e);
            return Any;
                } else {
                    JR.throw($jcaughtN70358);
                }
            } }
        }
    }
    multi method getLock_1($fileOutputStream is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::AbFileOutputStream')) }) {
        {
            LEAVE {
            $!jf_logUtil.putF_3('Finally - Closing FileOutputStream', self, 'getLock');
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($fileOutputStream);; Nil; }
            my $fileLock = self.getLock_1($fileOutputStream.getChannel_0());
            return $fileLock;
            CATCH { default {
                my $jcaughtN70565 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70565, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70565;
            $!jf_logUtil.put_4('Exception returns null', self, 'getLock', $e);
            return Any;
                } else {
                    JR.throw($jcaughtN70565);
                }
            } }
        }
    }
    multi method getLock_1($fileChannel is copy where { !.defined || JR.instanceOf($_, JR.c('java::nio::channels::FileChannel')) }) {
        {
            LEAVE {
            $!jf_logUtil.putF_3('Finally - Closing FileChannel', self, 'getLock');
            $fileChannel.close_0();; Nil; }
            my $fileLock = $fileChannel.tryLock_0();
            return $fileLock;
            CATCH { default {
                my $jcaughtN70872 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70872, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70872;
            $!jf_logUtil.put_4('Exception returns null', self, 'getLock', $e);
            return Any;
                } else {
                    JR.throw($jcaughtN70872);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::io::file::FileLockUtil', org::allbinary::logic::io::file::FileLockUtil);


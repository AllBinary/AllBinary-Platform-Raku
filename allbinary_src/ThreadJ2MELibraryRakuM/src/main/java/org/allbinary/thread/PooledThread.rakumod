# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Thread;
my $jci_PooledThread;

class org::allbinary::thread::PooledThread is java::lang::Thread {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_threadObjectUtil is rw = Any;
    has $.jf_threadPool is rw = Any;
    has $.jf_INTERRUPT_EXCEPTION is rw = Any;

    submethod TWEAK() { $jci_PooledThread or org::allbinary::thread::PooledThread.jclinit; }

    method jclinit() {
        return if $jci_PooledThread;
        $jci_PooledThread = True;
        java::lang::Thread.jclinit;
    }

    method initFields_PooledThread() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_threadObjectUtil = JR.c('org::allbinary::thread::ThreadObjectUtil').getInstance_0();
        $!jf_INTERRUPT_EXCEPTION = 'Exit InterruptedException';
        self;
    }
    method jinit_PooledThread_1($threadPool is copy) {
        self.jinit_Thread_1($threadPool.createName_0());
        self.initFields_PooledThread();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_CONSTRUCTOR, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_threadPool = $threadPool;
        self;
    }
    method run_0() {
        $!jf_threadPool.threadStarted_0();
        while (True) {
            my $task2 = $!jf_threadObjectUtil.jf_NULL_PRIORITY_RUNNABLE;
            {
                $task2 = $!jf_threadPool.getTask_0();
                $!jf_threadPool.jf_runningTask = True;
                $!jf_threadPool.startTask_1($task2);
                CATCH { default {
                    my $jcaughtN70014 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN70014, JR.c('java::lang::InterruptedException'))) {
                        my $ex = $jcaughtN70014;
                my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
                $logUtil.putF_3($!jf_INTERRUPT_EXCEPTION, self, $!jf_commonStrings.jf_RUN);
                last;
                    } else {
                        JR.throw($jcaughtN70014);
                    }
                } }
            }
            if ((JR.same($task2, $!jf_threadObjectUtil.jf_NULL_PRIORITY_RUNNABLE))) {
                last;
            }
            {
                $task2.run_0();
                $!jf_threadPool.completedTask_1($task2);
                $!jf_threadPool.jf_runningTask = False;
                CATCH { default {
                    my $jcaughtN70317 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN70317, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN70317;
                my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
                $logUtil.put_4(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_commonStrings.jf_EXCEPTION_LABEL).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($task2)).toString_0(), self, $!jf_commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN70317);
                    }
                } }
            }
        }
        $!jf_threadPool.threadStopped_0();
    }
}


JR.register('org::allbinary::thread::PooledThread', org::allbinary::thread::PooledThread);


# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ThreadPool;
my $jci_PrimaryThreadPool;
my $jsf_PrimaryThreadPool__THREAD_POOL = Any;

class org::allbinary::thread::PrimaryThreadPool is org::allbinary::thread::ThreadPool {

    submethod TWEAK() { $jci_PrimaryThreadPool or org::allbinary::thread::PrimaryThreadPool.jclinit; }

    method jclinit() {
        return if $jci_PrimaryThreadPool;
        $jci_PrimaryThreadPool = True;
        org::allbinary::thread::ThreadPool.jclinit;
        $jsf_PrimaryThreadPool__THREAD_POOL = JR.c('org::allbinary::thread::ThreadPool').new.jinit_ThreadPool_3('Primary', 1, JR.c('org::allbinary::thread::ThreadPool').jsget_NORMAL_PRIORITY);
    }
    method jsget_THREAD_POOL() is rw { $jci_PrimaryThreadPool or org::allbinary::thread::PrimaryThreadPool.jclinit; $jsf_PrimaryThreadPool__THREAD_POOL }

    method initFields_PrimaryThreadPool() {
        self;
    }
    method getInstance_0() {
        $jci_PrimaryThreadPool or org::allbinary::thread::PrimaryThreadPool.jclinit;
        return $jsf_PrimaryThreadPool__THREAD_POOL;
    }
    method jinit_PrimaryThreadPool_3($poolName is copy, $numThreads is copy, $priority is copy) {
        self.jinit_ThreadPool_3($poolName, $numThreads, $priority);
        self.initFields_PrimaryThreadPool();
        self;
    }
    method runTask_1($task is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($task)).appendlong_1(JR.c('java::lang::System').currentTimeMillis_0()).toString_0(), self, self.jf_threadPoolStrings.jf_ADD_TASK);
        self.org::allbinary::thread::ThreadPool::runTask_1($task);
    }
    method startTask_1($task is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_threadPoolStrings.jf_START_TASK).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($task)).toString_0(), self, self.jf_commonStrings.jf_RUN);
    }
    method completedTask_1($task is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_threadPoolStrings.jf_COMPLETE_TASK).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($task)).toString_0(), self, self.jf_commonStrings.jf_RUN);
    }
}


JR.register('org::allbinary::thread::PrimaryThreadPool', org::allbinary::thread::PrimaryThreadPool);


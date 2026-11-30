# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ThreadPool;
my $jci_SecondaryThreadPool;
my $jsf_SecondaryThreadPool__instance = Any;

class org::allbinary::thread::SecondaryThreadPool is org::allbinary::thread::ThreadPool {

    submethod TWEAK() { $jci_SecondaryThreadPool or org::allbinary::thread::SecondaryThreadPool.jclinit; }

    method jclinit() {
        return if $jci_SecondaryThreadPool;
        $jci_SecondaryThreadPool = True;
        org::allbinary::thread::ThreadPool.jclinit;
        $jsf_SecondaryThreadPool__instance = JR.c('org::allbinary::thread::SecondaryThreadPool').new.jinit_SecondaryThreadPool_3('Secondary', 1, JR.c('org::allbinary::thread::ThreadPool').jsget_NORMAL_PRIORITY);
    }
    method jsget_instance() is rw { $jci_SecondaryThreadPool or org::allbinary::thread::SecondaryThreadPool.jclinit; $jsf_SecondaryThreadPool__instance }

    method initFields_SecondaryThreadPool() {
        self;
    }
    method getInstance_0() {
        $jci_SecondaryThreadPool or org::allbinary::thread::SecondaryThreadPool.jclinit;
        return $jsf_SecondaryThreadPool__instance;
    }
    method jinit_SecondaryThreadPool_3($poolName is copy, $numThreads is copy, $priority is copy) {
        self.jinit_ThreadPool_3($poolName, $numThreads, $priority);
        self.initFields_SecondaryThreadPool();
        self;
    }
    method runTask_1($task is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($task)).appendlong_1(JR.c('java::lang::System').currentTimeMillis_0()).toString_0(), self, self.jf_threadPoolStrings.jf_ADD_TASK);
        self.org::allbinary::thread::ThreadPool::runTask_1($task);
    }
    method startTask_1($task is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_threadPoolStrings.jf_START_TASK).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($task)).appendlong_1(JR.c('java::lang::System').currentTimeMillis_0()).toString_0(), self, self.jf_commonStrings.jf_RUN);
    }
    method completedTask_1($task is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_threadPoolStrings.jf_COMPLETE_TASK).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($task)).appendlong_1(JR.c('java::lang::System').currentTimeMillis_0()).toString_0(), self, self.jf_commonStrings.jf_RUN);
    }
}


JR.register('org::allbinary::thread::SecondaryThreadPool', org::allbinary::thread::SecondaryThreadPool);


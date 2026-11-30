# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ThreadPool;
my $jci_MusicThreadPool;
my $jsf_MusicThreadPool__THREAD_POOL = Any;

class org::allbinary::thread::MusicThreadPool is org::allbinary::thread::ThreadPool {

    submethod TWEAK() { $jci_MusicThreadPool or org::allbinary::thread::MusicThreadPool.jclinit; }

    method jclinit() {
        return if $jci_MusicThreadPool;
        $jci_MusicThreadPool = True;
        org::allbinary::thread::ThreadPool.jclinit;
        $jsf_MusicThreadPool__THREAD_POOL = JR.c('org::allbinary::thread::ThreadPool').new.jinit_ThreadPool_3('Music', 2, JR.c('org::allbinary::thread::ThreadPool').jsget_NORMAL_PRIORITY);
    }
    method jsget_THREAD_POOL() is rw { $jci_MusicThreadPool or org::allbinary::thread::MusicThreadPool.jclinit; $jsf_MusicThreadPool__THREAD_POOL }

    method initFields_MusicThreadPool() {
        self;
    }
    method getInstance_0() {
        $jci_MusicThreadPool or org::allbinary::thread::MusicThreadPool.jclinit;
        return $jsf_MusicThreadPool__THREAD_POOL;
    }
    method jinit_MusicThreadPool_3($poolName is copy, $numThreads is copy, $priority is copy) {
        self.jinit_ThreadPool_3($poolName, $numThreads, $priority);
        self.initFields_MusicThreadPool();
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


JR.register('org::allbinary::thread::MusicThreadPool', org::allbinary::thread::MusicThreadPool);


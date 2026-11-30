# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ThreadPool;
my $jci_ImageThreadPool;
my $jsf_ImageThreadPool__instance = Any;

class org::allbinary::thread::ImageThreadPool is org::allbinary::thread::ThreadPool {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ImageThreadPool or org::allbinary::thread::ImageThreadPool.jclinit; }

    method jclinit() {
        return if $jci_ImageThreadPool;
        $jci_ImageThreadPool = True;
        org::allbinary::thread::ThreadPool.jclinit;
        $jsf_ImageThreadPool__instance = JR.c('org::allbinary::thread::ImageThreadPool').new.jinit_ImageThreadPool_3('ImageLoader', 1, JR.c('org::allbinary::thread::ThreadPool').jsget_NORMAL_PRIORITY);
    }
    method jsget_instance() is rw { $jci_ImageThreadPool or org::allbinary::thread::ImageThreadPool.jclinit; $jsf_ImageThreadPool__instance }

    method initFields_ImageThreadPool() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_ImageThreadPool or org::allbinary::thread::ImageThreadPool.jclinit;
        return $jsf_ImageThreadPool__instance;
    }
    method jinit_ImageThreadPool_3($poolName is copy, $numThreads is copy, $priority is copy) {
        self.jinit_ThreadPool_3($poolName, $numThreads, $priority);
        self.initFields_ImageThreadPool();
        self;
    }
    method runTask_1($task is copy) {
        self.org::allbinary::thread::ThreadPool::runTask_1($task);
    }
    method startTask_1($task is copy) {
    }
    method completedTask_1($task is copy) {
    }
}


JR.register('org::allbinary::thread::ImageThreadPool', org::allbinary::thread::ImageThreadPool);


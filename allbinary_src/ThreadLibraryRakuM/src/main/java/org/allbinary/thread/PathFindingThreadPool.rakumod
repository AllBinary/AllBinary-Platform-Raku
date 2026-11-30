# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ThreadPool;
my $jci_PathFindingThreadPool;
my $jsf_PathFindingThreadPool__instance = Any;

class org::allbinary::thread::PathFindingThreadPool is org::allbinary::thread::ThreadPool {

    submethod TWEAK() { $jci_PathFindingThreadPool or org::allbinary::thread::PathFindingThreadPool.jclinit; }

    method jclinit() {
        return if $jci_PathFindingThreadPool;
        $jci_PathFindingThreadPool = True;
        org::allbinary::thread::ThreadPool.jclinit;
        $jsf_PathFindingThreadPool__instance = JR.c('org::allbinary::thread::PathFindingThreadPool').new.jinit_PathFindingThreadPool_3('PathFinding', 1, 1);
    }
    method jsget_instance() is rw { $jci_PathFindingThreadPool or org::allbinary::thread::PathFindingThreadPool.jclinit; $jsf_PathFindingThreadPool__instance }

    method initFields_PathFindingThreadPool() {
        self;
    }
    method getInstance_0() {
        $jci_PathFindingThreadPool or org::allbinary::thread::PathFindingThreadPool.jclinit;
        return $jsf_PathFindingThreadPool__instance;
    }
    method jinit_PathFindingThreadPool_3($poolName is copy, $numThreads is copy, $priority is copy) {
        self.jinit_ThreadPool_3($poolName, $numThreads, JR.c('org::allbinary::thread::ThreadPool').jsget_NORMAL_PRIORITY);
        self.initFields_PathFindingThreadPool();
        self;
    }
    method runTaskWithPriority_1($task is copy) {
        self.org::allbinary::thread::ThreadPool::runTaskWithPriority_1($task);
    }
    method runTask_1($task is copy) {
        self.org::allbinary::thread::ThreadPool::runTask_1($task);
    }
    method startTask_1($task is copy) {
    }
    method completedTask_1($task is copy) {
    }
}


JR.register('org::allbinary::thread::PathFindingThreadPool', org::allbinary::thread::PathFindingThreadPool);


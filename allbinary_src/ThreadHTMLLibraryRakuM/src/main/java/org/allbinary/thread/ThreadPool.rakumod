# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThreadPool;
my $jsf_ThreadPool__NORMAL_PRIORITY = 5;

class org::allbinary::thread::ThreadPool is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_NULL_RUNNABLE is rw = Any;
    has $.jf_threadPoolStrings is rw = Any;
    has $.jf_threadObjectUtil is rw = Any;
    has $.jf_isAlive is rw = False;
    has $.jf_taskQueue is rw = Any;
    has $.jf_numThreads is rw = 0;
    has $.jf_runningTask is rw = False;
    has $.jf_currentPriorityRunnable is rw = Any;

    submethod TWEAK() { $jci_ThreadPool or org::allbinary::thread::ThreadPool.jclinit; }

    method jclinit() {
        return if $jci_ThreadPool;
        $jci_ThreadPool = True;
    }
    method jsget_NORMAL_PRIORITY() is rw { $jci_ThreadPool or org::allbinary::thread::ThreadPool.jclinit; $jsf_ThreadPool__NORMAL_PRIORITY }

    method initFields_ThreadPool() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_NULL_RUNNABLE = JR.c('org::allbinary::thread::NullRunnable').getInstance_0();
        $!jf_threadPoolStrings = JR.c('org::allbinary::thread::ThreadPoolStrings').getInstance_0();
        $!jf_threadObjectUtil = JR.c('org::allbinary::thread::ThreadObjectUtil').getInstance_0();
        $!jf_taskQueue = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_currentPriorityRunnable = $!jf_threadObjectUtil.jf_NULL_PRIORITY_RUNNABLE;
        self;
    }
    method jinit_ThreadPool_3($poolName is copy, $numThreads is copy, $priority is copy) {
        self.jinit_Object_0();
        self.initFields_ThreadPool();
        self;
    }
    method runAPriorityTask_0() {
        if ((!$!jf_currentPriorityRunnable.isDone_0())) {
            $!jf_currentPriorityRunnable.run_0();
        } else {
            my $runnable = self.getTask_0();
            if ((JR.same($runnable, $!jf_NULL_RUNNABLE))) {
                return;
            }
            $!jf_currentPriorityRunnable = $runnable;
            if ((!((JR.same($!jf_currentPriorityRunnable, $!jf_threadObjectUtil.jf_NULL_PRIORITY_RUNNABLE))))) {
                $!jf_currentPriorityRunnable.reset_0();
                $!jf_currentPriorityRunnable.run_0();
            }
        }
    }
    method runATask_0() {
        my $runnable = self.getTask_0();
        if ((($runnable).defined)) {
            $runnable.run_0();
        }
    }
    method init_0() {
        if ((!$!jf_isAlive)) {
            $!jf_isAlive = True;
            $!jf_taskQueue = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        }
    }
    method runTaskWithPriority_1($task is copy) {
        if ((!$!jf_isAlive)) {
            self.init_0();
        }
        if ((($task).defined)) {
            my $size = $!jf_taskQueue.size_0();
            my $runnable = Any;
            my $lowerPriorityRunnable = $!jf_threadObjectUtil.jf_NULL_PRIORITY_RUNNABLE;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $runnable = $!jf_taskQueue.get_1($index);
                if (($runnable.getPriority_0() > $task.getPriority_0())) {
                    $lowerPriorityRunnable = $runnable;
                    last;
                }
            }
            }
            if ((JR.same($lowerPriorityRunnable, $!jf_threadObjectUtil.jf_NULL_PRIORITY_RUNNABLE))) {
                $!jf_taskQueue.add_1($task);
            } else {
                my $index = $!jf_taskQueue.indexOf_1($lowerPriorityRunnable);
                $!jf_taskQueue.addAt_2($index, $task);
            }
        }
    }
    method runTask_1($task is copy) {
        if ((!$!jf_isAlive)) {
            self.init_0();
        }
        if ((($task).defined)) {
            $!jf_taskQueue.add_1($task);
        }
    }
    method getTask_0() {
        if ($!jf_taskQueue.isEmpty_0()) {
            return $!jf_NULL_RUNNABLE;
        }
        return $!jf_taskQueue.removeAt_1(0);
    }
    method clear_0() {
        $!jf_taskQueue.clear_0();
    }
    method close_0() {
        if ($!jf_isAlive) {
            $!jf_isAlive = False;
            $!jf_taskQueue.clear_0();
            $!jf_currentPriorityRunnable = $!jf_threadObjectUtil.jf_NULL_PRIORITY_RUNNABLE;
        }
    }
    method join_0() {
        $!jf_isAlive = False;
        $!jf_taskQueue.clear_0();
        $!jf_currentPriorityRunnable = $!jf_threadObjectUtil.jf_NULL_PRIORITY_RUNNABLE;
    }
    method isBusy_0() {
        if ((!$!jf_isAlive)) {
            return False;
        }
        if (($!jf_taskQueue.size_0() > 0)) {
            return True;
        }
        if ($!jf_runningTask) {
            return True;
        }
        return False;
    }
    method threadStarted_0() {
    }
    method threadStopped_0() {
        if (($!jf_numThreads == 1)) {
            $!jf_isAlive = False;
            $!jf_taskQueue.clear_0();
            $!jf_currentPriorityRunnable = $!jf_threadObjectUtil.jf_NULL_PRIORITY_RUNNABLE;
        }
    }
    method startTask_1($task is copy) {
    }
    method completedTask_1($task is copy) {
    }
}


JR.register('org::allbinary::thread::ThreadPool', org::allbinary::thread::ThreadPool);


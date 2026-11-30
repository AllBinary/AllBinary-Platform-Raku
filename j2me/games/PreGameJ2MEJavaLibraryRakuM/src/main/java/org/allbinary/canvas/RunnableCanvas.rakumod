# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::displayable::MyCanvas;
need org::allbinary::thread::RunnableInterface;
my $jci_RunnableCanvas;

class org::allbinary::canvas::RunnableCanvas is org::allbinary::graphics::displayable::MyCanvas does org::allbinary::thread::RunnableInterface {
    has $.jf_nullUtil is rw = Any;
    has $.jf_stdUtil is rw = Any;
    has $.jf_systemWrapper is rw = Any;
    has $.jf_tsUtil is rw = Any;
    has $.jf_thread is rw = Any;
    has $.jf_currentThread is rw = Any;
    has $.jf_running is rw = False;
    has $.jf_loopTimeHelper is rw = Any;
    has $.jf_runnableCanvasRefreshHelper is rw = Any;
    has $.jf_commonLabels is rw = Any;
    has $.jf_threadObjectUtil is rw = Any;
    has $.jf_SET_RUNNING is rw = Any;
    has $.jf_IS_RUNNING is rw = Any;
    has $.jf_THREAD is rw = Any;
    has $.jf_NOT_EQUAL is rw = Any;
    has $.jf_PAUSE_SLEEP is rw = Any;
    has $.jf_START_PAUSE is rw = Any;
    has $.jf_END_PAUSE is rw = Any;
    has $.jf_PROCESS_LOOP_SLEEP is rw = Any;
    has $.jf_pauseWait is rw = 0;
    has $.jf_notified is rw = False;

    submethod TWEAK() { $jci_RunnableCanvas or org::allbinary::canvas::RunnableCanvas.jclinit; }

    method jclinit() {
        return if $jci_RunnableCanvas;
        $jci_RunnableCanvas = True;
        org::allbinary::graphics::displayable::MyCanvas.jclinit;
    }

    method initFields_RunnableCanvas() {
        $!jf_nullUtil = JR.c('org::allbinary::logic::NullUtil').getInstance_0();
        $!jf_stdUtil = JR.c('org::allbinary::logic::StdUtil').getInstance_0();
        $!jf_systemWrapper = JR.c('org::allbinary::logic::ABSystemWrapper').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_thread = JR.c('org::allbinary::thread::NullThread').jsget_NULL_THREAD;
        $!jf_currentThread = JR.c('org::allbinary::thread::NullThread').jsget_NULL_THREAD;
        $!jf_loopTimeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').getInstance_0().jf_WAIT);
        $!jf_runnableCanvasRefreshHelper = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        $!jf_threadObjectUtil = JR.c('org::allbinary::thread::ThreadObjectUtil').getInstance_0();
        $!jf_SET_RUNNING = 'setRunning';
        $!jf_IS_RUNNING = 'isRunning';
        $!jf_THREAD = 'Thread: ';
        $!jf_NOT_EQUAL = ' != ';
        $!jf_PAUSE_SLEEP = 'pause sleep';
        $!jf_START_PAUSE = 'start pause - game thread sleep at: ';
        $!jf_END_PAUSE = 'end pause - game thread sleep at: ';
        $!jf_PROCESS_LOOP_SLEEP = 'processLoopSleep';
        $!jf_pauseWait = 0;
        $!jf_notified = False;
        self;
    }
    method jinit_RunnableCanvas_3($commandListener is copy, $childNameList is copy, $hasParam is copy) {
        self.jinit_MyCanvas_2(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_UNKNOWN, $childNameList);
        self.initFields_RunnableCanvas();
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('RunnableCanvas delay: ').appendint_1($!jf_loopTimeHelper.jf_delay).toString_0(), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_runnableCanvasRefreshHelper = JR.c('org::allbinary::canvas::RunnableCanvasRefreshHelper').new.jinit_RunnableCanvasRefreshHelper_1(self);
        if ((($commandListener).defined)) {
            self.initCommands_1($commandListener);
        } elsif ($hasParam) {
            self.jf_logUtil.putF_3('commandListener was null', self, 'initCommands');
        }
        self;
    }
    method initCommands_1($cmdListener is copy) {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_NOT_IMPLEMENTED, self, 'initCommands');
    }
    method isMainCanvas_0() {
        if (((self.getCustomCommandListener_0()).defined)) {
            return True;
        } else {
            return False;
        }
    }
    method setThread_1($thread is copy) {
        $!jf_thread = $thread;
    }
    method setRunning_1($running is copy) {
        $!jf_running = $running;
        if ((!$!jf_running)) {
            $!jf_thread = JR.c('org::allbinary::thread::NullThread').jsget_NULL_THREAD;
            {;
                $!jf_threadObjectUtil.notifyObject_1(self);
            }
        }
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_IS_RUNNING).appendboolean_1($!jf_running).toString_0(), self, $!jf_SET_RUNNING);
    }
    method isRunning_0() {
        if ((JR.same($!jf_thread, $!jf_currentThread))) {
            return $!jf_running;
        } else {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($!jf_THREAD);
            if ((($!jf_thread).defined)) {
                $stringBuffer.append_1($!jf_thread.toString_0());
            }
            $stringBuffer.append_1($!jf_NOT_EQUAL);
            if ((($!jf_currentThread).defined)) {
                $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($!jf_currentThread));
            }
            self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_IS_RUNNING);
            return False;
        }
    }
    method getLoopTimeHelperP_0() {
        return $!jf_loopTimeHelper;
    }
    method setWait_1($wait is copy) {
        $!jf_loopTimeHelper.jf_delay = $wait;
        $!jf_pauseWait = JR.i64($wait * 3);
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('setWait - delay: ').appendint_1($!jf_loopTimeHelper.jf_delay).toString_0(), self, self.jf_commonStrings.jf_CONSTRUCTOR);
    }
    method getWait_0() {
        return $!jf_loopTimeHelper.jf_delay;
    }
    method setCurrentThread_0() {
        $!jf_currentThread = JR.c('java::lang::Thread').currentThread_0();
    }
    method setCurrentThreadFake_0() {
        $!jf_currentThread = $!jf_thread;
    }
    method showNotify_0() {
        {
            self.stopWaiting_0();
            CATCH { default {
                my $jcaughtN80301 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80301, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80301;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'showNotify', $e);
                } else {
                    JR.throw($jcaughtN80301);
                }
            } }
        }
    }
    method stopWaiting_0() {
        $!jf_notified = True;
        {;
            $!jf_threadObjectUtil.notifyObject_1(self);
        }
        self.repaint_0();
    }
    method waitOnNotify_1($wait is copy) {
        if ((!$!jf_notified)) {
            if (($wait > 0)) {
                $!jf_threadObjectUtil.waitObjectFor_2(self, $wait);
            } else {
                $!jf_threadObjectUtil.waitObject_1(self);
            }
        }
    }
    method processSleep_0() {
        JR.c('java::lang::Thread').sleep_1($!jf_pauseWait);
    }
    method isPausable_0() {
        return False;
    }
    method processGameSleep_1($sleep is copy) {
        JR.c('java::lang::Thread').sleep_1($sleep);
    }
    method processLoopSleep_0() {
        $!jf_runnableCanvasRefreshHelper.process_0();
        if (self.isPaused_0()) {
            my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((self.isRunning_0() && (!self.isSingleThread_0()))) {
                $stringMaker.delete_2(0, $stringMaker.length_0());
                my $currentTimeMillis = $!jf_systemWrapper.currentTimeMillis_0();
                self.jf_logUtil.putF_3($stringMaker.append_1($!jf_START_PAUSE).appendlong_1($currentTimeMillis).append_1($!jf_PAUSE_SLEEP).appendlong_1($!jf_pauseWait).toString_0(), self, $!jf_PROCESS_LOOP_SLEEP);
                while (((self.isPaused_0() && self.isRunning_0()) && (!self.isSingleThread_0()))) {
                    self.processSleep_0();
                    if ((!self.isPausable_0())) {
                        $stringMaker.delete_2(0, $stringMaker.length_0());
                        self.jf_logUtil.putF_3($stringMaker.append_1($!jf_END_PAUSE).appendlong_1($currentTimeMillis).toString_0(), self, $!jf_PROCESS_LOOP_SLEEP);
                        return;
                    }
                }
            }
        }
        my $elapsedTime = $!jf_loopTimeHelper.getElapsedTNT_0();
        my $wait = $!jf_loopTimeHelper.jf_delay;
        if (($elapsedTime > $wait)) {
            $elapsedTime = $wait;
        } else {
            self.processGameSleep_1(JR.i64($wait - $elapsedTime));
        }
    }
    method isSingleThread_0() {
        return False;
    }
    method run_0() {
        self.setCurrentThread_0();
    }
    method end2_0() {
    }
    method getType_0() {
        return JR.i32(-1);
    }
}


JR.register('org::allbinary::canvas::RunnableCanvas', org::allbinary::canvas::RunnableCanvas);


# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::RunnableInterface;
my $jci_AbstractInputAutomationWorker;

class org::allbinary::input::automation::module::AbstractInputAutomationWorker is java::lang::Object does org::allbinary::thread::RunnableInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_index is rw = 0;
    has $.jf_running is rw = False;
    has $.jf_inputAutomationActionInterface is rw = Any;
    has $.jf_captureWorkerInterface is rw = Any;
    has $.jf_imageComparisonWorker is rw = Any;
    has $.jf_motionRectanglesWorker is rw = Any;
    has $.jf_captureThread is rw = Any;

    submethod TWEAK() { $jci_AbstractInputAutomationWorker or org::allbinary::input::automation::module::AbstractInputAutomationWorker.jclinit; }

    method jclinit() {
        return if $jci_AbstractInputAutomationWorker;
        $jci_AbstractInputAutomationWorker = True;
    }

    method initFields_AbstractInputAutomationWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_AbstractInputAutomationWorker_1($inputAutomationActionInterface is copy) {
        self.jinit_Object_0();
        self.initFields_AbstractInputAutomationWorker();
        self;
    }
    method setThread_1($thread is copy) {
    }
    method isRunning_0() {
        return $!jf_running;
    }
    method setRunning_1($running is copy) {
        $!jf_running = $running;
    }
    method isAnyDataWorkerRunning_0() {
        if (((($!jf_captureThread).defined) && (((($!jf_captureThread.isAlive_0() || self.getCaptureWorker_0().isRunning_0()) || self.getMotionRectanglesWorker_0().isRunning_0()) || self.getImageComparisonWorker_0().isRunning_0())))) {
            return True;
        }
        return False;
    }
    method startDataWorkers_0() {
        if ((!self.isAnyDataWorkerRunning_0())) {
            $!jf_captureThread = JR.c('java::lang::Thread').new.jinit_Thread_1(self.getCaptureWorker_0());
            $!jf_logUtil.putF_3((JR.s('Starting CaptureWorkers - Need more images - Thread State: ') ~ JR.s($!jf_captureThread.getState_0().toString_0())), self, 'startCaptureWorkers');
            $!jf_captureThread.start_0();
        }
    }
    method waitForDataWorkers_0() {
        while (self.isAnyDataWorkerRunning_0()) {
            $!jf_logUtil.putF_3('Waiting', self, $!jf_commonStrings.jf_RUN);
            JR.c('java::lang::Thread').sleep_1(250);
        }
    }
    method stopDataWorkers_0() {
        self.getCaptureWorker_0().setRunning_1(False);
    }
    method process_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method run_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_RUN);
            self.setRunning_1(True);
            my $timeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(1000);
            while (self.isRunning_0()) {
                $timeHelper.setStartTimeTNT_0();
                self.process_0();
                JR.inc('LONG', $!jf_index, 1);
                $!jf_logUtil.putF_3((JR.s((JR.s((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ELAPSED) ~ JR.str($timeHelper.getElapsedTNT_0()))) ~ JR.s(' Index: '))) ~ JR.str($!jf_index)), self, $!jf_commonStrings.jf_RUN);
            }
            self.stopDataWorkers_0();
            self.waitForDataWorkers_0();
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN71208 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71208, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71208;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN71208);
                }
            } }
        }
    }
    method getInputAutomationActionInterface_0() {
        return $!jf_inputAutomationActionInterface;
    }
    method setInputAutomationActionInterface_1($inputAutomationActionInterface is copy) {
        $!jf_inputAutomationActionInterface = $inputAutomationActionInterface;
    }
    method getCaptureWorker_0() {
        return $!jf_captureWorkerInterface;
    }
    method setCaptureWorker_1($captureWorkerInterface is copy) {
        $!jf_captureWorkerInterface = $captureWorkerInterface;
    }
    method getImageComparisonWorker_0() {
        return $!jf_imageComparisonWorker;
    }
    method setImageComparisonWorker_1($imageComparisonWorker is copy) {
        $!jf_imageComparisonWorker = $imageComparisonWorker;
    }
    method getMotionRectanglesWorker_0() {
        return $!jf_motionRectanglesWorker;
    }
    method setMotionRectanglesWorker_1($motionRectanglesWorker is copy) {
        $!jf_motionRectanglesWorker = $motionRectanglesWorker;
    }
}


JR.register('org::allbinary::input::automation::module::AbstractInputAutomationWorker', org::allbinary::input::automation::module::AbstractInputAutomationWorker);


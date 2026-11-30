# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
need org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener;
my $jci_SaveCapturedImageWorker;

class org::allbinary::input::media::image::capture::SaveCapturedImageWorker is org::allbinary::logic::util::event::handler::BasicEventHandler does org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_running is rw = False;
    has $.jf_capturedImageWorkerResultsEventVector is rw = Any;

    submethod TWEAK() { $jci_SaveCapturedImageWorker or org::allbinary::input::media::image::capture::SaveCapturedImageWorker.jclinit; }

    method jclinit() {
        return if $jci_SaveCapturedImageWorker;
        $jci_SaveCapturedImageWorker = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
    }

    method initFields_SaveCapturedImageWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_capturedImageWorkerResultsEventVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_SaveCapturedImageWorker_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_SaveCapturedImageWorker();
        self;
    }
    method isRunning_0() {
        return $!jf_running;
    }
    method setRunning_1($running is copy) {
        $!jf_running = $running;
    }
    method onCaptureEvent_1($capturedImageEvent is copy) {
        $!jf_capturedImageWorkerResultsEventVector.add_1($capturedImageEvent);
        self.run_0();
    }
    method onEvent_1($allBinaryEventObject is copy) {
        self.onCaptureEvent_1($allBinaryEventObject);
    }
    method run_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_RUN);
            self.setRunning_1(True);
            my $timeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(1000);
            $timeHelper.setStartTimeTNT_0();
            my $capturedImageWorkerResultsEvent = ($!jf_capturedImageWorkerResultsEventVector.get_1(0));
            my $screenBufferedImage = $capturedImageWorkerResultsEvent.getBufferedImage_0();
            JR.c('org::allbinary::input::media::image::capture::CapturedImageInputOutput').new.jinit_CapturedImageInputOutput_0().save_2($screenBufferedImage, $capturedImageWorkerResultsEvent.getFrame_0());
            $!jf_capturedImageWorkerResultsEventVector.remove_1($capturedImageWorkerResultsEvent);
            $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ELAPSED) ~ JR.str($timeHelper.getElapsedTNT_0())), self, $!jf_commonStrings.jf_RUN);
            self.setRunning_1(False);
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN69812 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69812, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69812;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN69812);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::media::image::capture::SaveCapturedImageWorker', org::allbinary::input::media::image::capture::SaveCapturedImageWorker);


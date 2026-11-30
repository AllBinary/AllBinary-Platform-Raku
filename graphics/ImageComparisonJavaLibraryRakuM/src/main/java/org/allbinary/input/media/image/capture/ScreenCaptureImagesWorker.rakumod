# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
need org::allbinary::input::media::image::capture::CaptureWorkerInterface;
my $jci_ScreenCaptureImagesWorker;
my $jsf_ScreenCaptureImagesWorker__index = 0;

class org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker is org::allbinary::logic::util::event::handler::BasicEventHandler does org::allbinary::input::media::image::capture::CaptureWorkerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_running is rw = False;
    has $.jf_screenScavangerRobot is rw = Any;

    submethod TWEAK() { $jci_ScreenCaptureImagesWorker or org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker.jclinit; }

    method jclinit() {
        return if $jci_ScreenCaptureImagesWorker;
        $jci_ScreenCaptureImagesWorker = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
    }
    method jsget_index() is rw { $jci_ScreenCaptureImagesWorker or org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker.jclinit; $jsf_ScreenCaptureImagesWorker__index }

    method initFields_ScreenCaptureImagesWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ScreenCaptureImagesWorker_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_ScreenCaptureImagesWorker();
        $!jf_screenScavangerRobot = JR.c('org::allbinary::input::media::image::capture::ScreenScavangerRobot').new.jinit_ScreenScavangerRobot_0();
        $jsf_ScreenCaptureImagesWorker__index = JR.c('org::allbinary::input::media::image::capture::ProcessingFrameIndexFactory').next_0();
        self;
    }
    method isRunning_0() {
        return $!jf_running;
    }
    method setRunning_1($running is copy) {
        $!jf_running = $running;
    }
    method setThread_1($thread is copy) {
    }
    method run_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_RUN);
            self.setRunning_1(True);
            my $timeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(1000);
            while (self.isRunning_0()) {
                $timeHelper.setStartTimeTNT_0();
                my $bufferedImage = $!jf_screenScavangerRobot.getScreenAsBufferedImages_0()[0];
                my $frame = $jsf_ScreenCaptureImagesWorker__index;
                JR.inc('LONG', $jsf_ScreenCaptureImagesWorker__index, 1);
                JR.c('org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton').getInstance_0().add_1(JR.c('org::allbinary::media::image::cache::BufferedImageFrameCacheable').new.jinit_BufferedImageFrameCacheable_2($bufferedImage, $frame));
                my $capturedImageEvent = JR.c('org::allbinary::input::media::image::capture::CapturedImageWorkerResultsEvent').new.jinit_CapturedImageWorkerResultsEvent_3(self, $frame, $bufferedImage);
                self.fireEvent_1($capturedImageEvent);
                $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ELAPSED) ~ JR.str($timeHelper.getElapsedTNT_0())), self, $!jf_commonStrings.jf_RUN);
                self.setRunning_1(False);
            }
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN70431 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70431, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70431;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN70431);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker', org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker);


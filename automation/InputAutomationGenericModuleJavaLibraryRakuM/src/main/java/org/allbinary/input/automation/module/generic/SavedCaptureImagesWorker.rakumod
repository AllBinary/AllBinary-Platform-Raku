# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
need org::allbinary::input::media::image::capture::CaptureWorkerInterface;
my $jci_SavedCaptureImagesWorker;
my $jsf_SavedCaptureImagesWorker__index = 0;

class org::allbinary::input::automation::module::generic::SavedCaptureImagesWorker is org::allbinary::logic::util::event::handler::BasicEventHandler does org::allbinary::input::media::image::capture::CaptureWorkerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_running is rw = False;
    has $.jf_screenScavangerRobot is rw = Any;
    has $.jf_savedCaptureGenericProfileDataWorkerType is rw = Any;

    submethod TWEAK() { $jci_SavedCaptureImagesWorker or org::allbinary::input::automation::module::generic::SavedCaptureImagesWorker.jclinit; }

    method jclinit() {
        return if $jci_SavedCaptureImagesWorker;
        $jci_SavedCaptureImagesWorker = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
    }
    method jsget_index() is rw { $jci_SavedCaptureImagesWorker or org::allbinary::input::automation::module::generic::SavedCaptureImagesWorker.jclinit; $jsf_SavedCaptureImagesWorker__index }

    method initFields_SavedCaptureImagesWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_SavedCaptureImagesWorker_1($savedCaptureGenericProfileDataWorkerType is copy) {
        self.jinit_BasicEventHandler_0();
        self.initFields_SavedCaptureImagesWorker();
        $!jf_savedCaptureGenericProfileDataWorkerType = $savedCaptureGenericProfileDataWorkerType;
        $!jf_screenScavangerRobot = JR.c('org::allbinary::input::media::image::capture::ScreenScavangerRobot').new.jinit_ScreenScavangerRobot_0();
        $jsf_SavedCaptureImagesWorker__index = JR.c('org::allbinary::input::media::image::capture::ProcessingFrameIndexFactory').next_0();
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
    method run_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_RUN);
            self.setRunning_1(True);
            my $timeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(1000);
            while (self.isRunning_0()) {
                $timeHelper.setStartTimeTNT_0();
                my $frame = $jsf_SavedCaptureImagesWorker__index;
                my $filePathStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $filePathStringBuffer.append_1($!jf_savedCaptureGenericProfileDataWorkerType.getPath_0());
                $filePathStringBuffer.append_1(JR.c('org::allbinary::logic::java::number::LongUtil').fillIn_1($frame.toString_0()));
                $filePathStringBuffer.append_1(JR.c('org::allbinary::logic::visual::media::MediaDataFactory').getInstance_0().jf_JPG.getExtension_0());
                my $filePath = $filePathStringBuffer.toString_0();
                $!jf_logUtil.putF_3((JR.s('Loading Image File Path: ') ~ JR.s($filePath)), self, $!jf_commonStrings.jf_RUN);
                my $file = JR.c('java::io::File').new.jinit_File_1($filePath);
                if ($file.isFile_0()) {
                    my $bufferedImage = JR.c('javax::imageio::ImageIO').read_1($file);
                    JR.inc('LONG', $jsf_SavedCaptureImagesWorker__index, 1);
                    JR.c('org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton').getInstance_0().add_1(JR.c('org::allbinary::media::image::cache::BufferedImageFrameCacheable').new.jinit_BufferedImageFrameCacheable_2($bufferedImage, $frame));
                    my $capturedImageEvent = JR.c('org::allbinary::input::media::image::capture::CapturedImageWorkerResultsEvent').new.jinit_CapturedImageWorkerResultsEvent_3(self, $frame, $bufferedImage);
                    self.fireEvent_1($capturedImageEvent);
                } else {
                    $!jf_logUtil.putF_3((JR.s('Could Not Load File: ') ~ JR.s($filePath)), self, $!jf_commonStrings.jf_RUN);
                }
                $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ELAPSED) ~ JR.str($timeHelper.getElapsedTNT_0())), self, $!jf_commonStrings.jf_RUN);
                self.setRunning_1(False);
            }
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN71965 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71965, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71965;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN71965);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::automation::module::generic::SavedCaptureImagesWorker', org::allbinary::input::automation::module::generic::SavedCaptureImagesWorker);


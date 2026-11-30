# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
need org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener;
my $jci_ImageComparisonWorker;

class org::allbinary::media::image::comparison::ImageComparisonWorker is org::allbinary::logic::util::event::handler::BasicEventHandler does org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_bufferedImageVector is rw = Any;
    has $.jf_imageComparatorConstraintsInterface is rw = Any;
    has $.jf_imageComparator is rw = Any;
    has $.jf_running is rw = False;
    has $.jf_index2 is rw = 0;

    submethod TWEAK() { $jci_ImageComparisonWorker or org::allbinary::media::image::comparison::ImageComparisonWorker.jclinit; }

    method jclinit() {
        return if $jci_ImageComparisonWorker;
        $jci_ImageComparisonWorker = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
    }

    method initFields_ImageComparisonWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_bufferedImageVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_ImageComparisonWorker_1($imageComparatorConstraintsInterface is copy) {
        self.jinit_BasicEventHandler_0();
        self.initFields_ImageComparisonWorker();
        $!jf_imageComparatorConstraintsInterface = $imageComparatorConstraintsInterface;
        $!jf_imageComparator = JR.c('org::allbinary::media::image::comparison::ImageComparator').new.jinit_ImageComparator_1($imageComparatorConstraintsInterface);
        self;
    }
    method isRunning_0() {
        return $!jf_running;
    }
    method setRunning_1($running is copy) {
        $!jf_running = $running;
    }
    method onCaptureEvent_1($capturedImageWorkerResultsEvent is copy) {
        $!jf_bufferedImageVector.add_1($capturedImageWorkerResultsEvent);
        if (($!jf_bufferedImageVector.size_0() > 1)) {
            self.run_0();
        }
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
            if ($!jf_imageComparatorConstraintsInterface.isFrameAllowed_1($!jf_index2)) {
                my $capturedImageWorkerResultsEvent = JR.newArray(2, Any);
                $capturedImageWorkerResultsEvent[0] = $!jf_bufferedImageVector.get_1(0);
                $capturedImageWorkerResultsEvent[1] = $!jf_bufferedImageVector.get_1(1);
                if (($!jf_imageComparatorConstraintsInterface.isImageValid_1($capturedImageWorkerResultsEvent[0].getBufferedImage_0()) && $!jf_imageComparatorConstraintsInterface.isImageValid_1($capturedImageWorkerResultsEvent[1].getBufferedImage_0()))) {
                    my $imageComparisonResult = $!jf_imageComparator.compare_5($capturedImageWorkerResultsEvent[0].getBufferedImage_0(), $capturedImageWorkerResultsEvent[1].getBufferedImage_0(), $capturedImageWorkerResultsEvent[0].getFrame_0(), $capturedImageWorkerResultsEvent[1].getFrame_0(), 0);
                    my $frame = $capturedImageWorkerResultsEvent[1].getFrame_0();
                    my $imageComparisonResultFrameCacheable = JR.c('org::allbinary::media::image::comparison::ImageComparisonResultFrameCacheable').new.jinit_ImageComparisonResultFrameCacheable_2($imageComparisonResult, $frame);
                    JR.c('org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton').getInstance_0().add_1($imageComparisonResultFrameCacheable);
                    self.fireEvent_1(JR.c('org::allbinary::media::image::comparison::ImageComparisonResultsEvent').new.jinit_ImageComparisonResultsEvent_2(self, $imageComparisonResult));
                    $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Image Comparison Result: ').append_1($imageComparisonResult.toString_0()).append_1(' for frame: ').appendlong_1($frame).toString_0(), self, $!jf_commonStrings.jf_RUN);
                } else {
                    $!jf_logUtil.putF_3('An Image Was Not Valid: Image Worker Event Processing terminated', self, $!jf_commonStrings.jf_RUN);
                }
            }
            $!jf_bufferedImageVector.remove_1(0);
            JR.inc('INT', $!jf_index2, 1);
            my $message = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Frame: ').appendint_1($!jf_index2).append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ELAPSED).appendlong_1($timeHelper.getElapsedTNT_0()).toString_0();
            $!jf_logUtil.putF_3($message, self, $!jf_commonStrings.jf_RUN);
            self.setRunning_1(False);
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN70499 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70499, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70499;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN70499);
                }
            } }
        }
    }
}


JR.register('org::allbinary::media::image::comparison::ImageComparisonWorker', org::allbinary::media::image::comparison::ImageComparisonWorker);


# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
need org::allbinary::media::image::comparison::ImageComparisonResultsListener;
my $jci_MotionRectanglesWorker;

class org::allbinary::media::image::comparison::motion::MotionRectanglesWorker is org::allbinary::logic::util::event::handler::BasicEventHandler does org::allbinary::media::image::comparison::ImageComparisonResultsListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_imageComparisonInfoVector is rw = Any;
    has $.jf_motionRectangleConstraintsInterface is rw = Any;
    has $.jf_index is rw = 0;
    has $.jf_running is rw = False;

    submethod TWEAK() { $jci_MotionRectanglesWorker or org::allbinary::media::image::comparison::motion::MotionRectanglesWorker.jclinit; }

    method jclinit() {
        return if $jci_MotionRectanglesWorker;
        $jci_MotionRectanglesWorker = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
    }

    method initFields_MotionRectanglesWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_imageComparisonInfoVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_MotionRectanglesWorker_1($motionRectangleConstraintsInterface is copy) {
        self.jinit_BasicEventHandler_0();
        self.initFields_MotionRectanglesWorker();
        $!jf_motionRectangleConstraintsInterface = $motionRectangleConstraintsInterface;
        self;
    }
    method onImageComparisonResultsEvent_1($imageComparisonResultsEvent is copy) {
        $!jf_imageComparisonInfoVector.add_1($imageComparisonResultsEvent);
        self.run_0();
    }
    method onEvent_1($allBinaryEventObject is copy) {
        self.onImageComparisonResultsEvent_1($allBinaryEventObject);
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
            $timeHelper.setStartTimeTNT_0();
            my $imageComparisonResultsEvent = $!jf_imageComparisonInfoVector.get_1(0);
            my $imageComparisonInfo = $imageComparisonResultsEvent.getImageComparisonResult_0();
            $!jf_logUtil.putF_3($imageComparisonInfo.toString_0(), self, $!jf_commonStrings.jf_RUN);
            my $allMotionRectangles = JR.c('org::allbinary::media::image::comparison::motion::AllMotionRectangles').new.jinit_AllMotionRectangles_1($imageComparisonInfo);
            JR.c('org::allbinary::media::image::comparison::motion::AllMotionRectanglesResultsCacheSingleton').getInstance_0().add_1(JR.c('org::allbinary::media::image::comparison::motion::MotionRectanglesResultsFrameCacheable').new.jinit_MotionRectanglesResultsFrameCacheable_2($allMotionRectangles, $imageComparisonInfo.getFrameTwo_0()));
            my $consolidatedMotionRectangles = JR.c('org::allbinary::media::image::comparison::motion::ConsolidateMotionRectangles').new.jinit_ConsolidateMotionRectangles_1($allMotionRectangles);
            JR.c('org::allbinary::media::image::comparison::motion::ConsolidatedMotionRectanglesResultsCacheSingleton').getInstance_0().add_1(JR.c('org::allbinary::media::image::comparison::motion::MotionRectanglesResultsFrameCacheable').new.jinit_MotionRectanglesResultsFrameCacheable_2($consolidatedMotionRectangles, $imageComparisonInfo.getFrameTwo_0()));
            my $constrainedMotionRectangles = JR.c('org::allbinary::media::image::comparison::motion::ConstrainedMotionRectangles').new.jinit_ConstrainedMotionRectangles_2($!jf_motionRectangleConstraintsInterface, $consolidatedMotionRectangles);
            $constrainedMotionRectangles.applyMotionRectangleConstraints_1($consolidatedMotionRectangles);
            JR.c('org::allbinary::media::image::comparison::motion::ConstrainedMotionRectanglesResultsCacheSingleton').getInstance_0().add_1(JR.c('org::allbinary::media::image::comparison::motion::MotionRectanglesResultsFrameCacheable').new.jinit_MotionRectanglesResultsFrameCacheable_2($constrainedMotionRectangles, $imageComparisonInfo.getFrameTwo_0()));
            self.fireEvent_1(JR.c('org::allbinary::media::image::comparison::motion::MotionRectanglesResultsEvent').new.jinit_MotionRectanglesResultsEvent_3(self, $imageComparisonInfo.getFrameTwo_0(), $constrainedMotionRectangles));
            $!jf_imageComparisonInfoVector.remove_1($imageComparisonResultsEvent);
            JR.inc('LONG', $!jf_index, 1);
            $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ELAPSED) ~ JR.str($timeHelper.getElapsedTNT_0())), self, $!jf_commonStrings.jf_RUN);
            self.setRunning_1(False);
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN70570 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70570, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70570;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN70570);
                }
            } }
        }
    }
}


JR.register('org::allbinary::media::image::comparison::motion::MotionRectanglesWorker', org::allbinary::media::image::comparison::motion::MotionRectanglesWorker);


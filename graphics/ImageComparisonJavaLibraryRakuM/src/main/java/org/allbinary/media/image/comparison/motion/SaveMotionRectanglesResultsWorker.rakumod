# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener;
my $jci_SaveMotionRectanglesResultsWorker;

class org::allbinary::media::image::comparison::motion::SaveMotionRectanglesResultsWorker is java::lang::Object does org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_running is rw = False;
    has $.jf_motionRectanglesVector is rw = Any;

    submethod TWEAK() { $jci_SaveMotionRectanglesResultsWorker or org::allbinary::media::image::comparison::motion::SaveMotionRectanglesResultsWorker.jclinit; }

    method jclinit() {
        return if $jci_SaveMotionRectanglesResultsWorker;
        $jci_SaveMotionRectanglesResultsWorker = True;
    }

    method initFields_SaveMotionRectanglesResultsWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_SaveMotionRectanglesResultsWorker_0() {
        self.jinit_Object_0();
        self.initFields_SaveMotionRectanglesResultsWorker();
        $!jf_motionRectanglesVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getMotionRectanglesVector_0() {
        return $!jf_motionRectanglesVector;
    }
    method onMotionRectanglesImageComparisonResultsEvent_1($motionRectanglesResultsEvent is copy) {
        self.getMotionRectanglesVector_0().add_1($motionRectanglesResultsEvent);
        self.run_0();
    }
    method onEvent_1($allBinaryEventObject is copy) {
        self.onMotionRectanglesImageComparisonResultsEvent_1($allBinaryEventObject);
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
            my $motionRectanglesResultsEvent = self.getMotionRectanglesVector_0().get_1(0);
            my $motionRectangles = $motionRectanglesResultsEvent.getMotionRectangles_0();
            JR.c('org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput').new.jinit_MotionRectanglesImageInputOutput_0().save_2($motionRectangles, $motionRectanglesResultsEvent.getFrame_0());
            self.getMotionRectanglesVector_0().remove_1($motionRectangles);
            $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ELAPSED) ~ JR.str($timeHelper.getElapsedTNT_0())), self, $!jf_commonStrings.jf_RUN);
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN69830 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69830, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69830;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN69830);
                }
            } }
        }
    }
}


JR.register('org::allbinary::media::image::comparison::motion::SaveMotionRectanglesResultsWorker', org::allbinary::media::image::comparison::motion::SaveMotionRectanglesResultsWorker);


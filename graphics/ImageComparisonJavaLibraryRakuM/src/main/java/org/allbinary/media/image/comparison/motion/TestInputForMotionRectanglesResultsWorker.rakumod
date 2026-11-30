# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener;
my $jci_TestInputForMotionRectanglesResultsWorker;

class org::allbinary::media::image::comparison::motion::TestInputForMotionRectanglesResultsWorker is java::lang::Object does org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_index is rw = 0;
    has $.jf_running is rw = False;
    has $.jf_motionRectanglesVector is rw = Any;

    submethod TWEAK() { $jci_TestInputForMotionRectanglesResultsWorker or org::allbinary::media::image::comparison::motion::TestInputForMotionRectanglesResultsWorker.jclinit; }

    method jclinit() {
        return if $jci_TestInputForMotionRectanglesResultsWorker;
        $jci_TestInputForMotionRectanglesResultsWorker = True;
    }

    method initFields_TestInputForMotionRectanglesResultsWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_TestInputForMotionRectanglesResultsWorker_0() {
        self.jinit_Object_0();
        self.initFields_TestInputForMotionRectanglesResultsWorker();
        $!jf_motionRectanglesVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getMotionRectanglesVector_0() {
        return $!jf_motionRectanglesVector;
    }
    method onMotionRectanglesImageComparisonResultsEvent_1($motionRectanglesImageComparisonResultsEvent is copy) {
        self.getMotionRectanglesVector_0().add_1($motionRectanglesImageComparisonResultsEvent.getMotionRectangles_0());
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
            my $motionRectangles = self.getMotionRectanglesVector_0().get_1(0);
            my $motionRectangleVector = $motionRectangles.getVector_0();
            if (($motionRectangleVector.size_0() > 0)) {
                my $rectangle = $motionRectangleVector.get_1(0);
                my $robotHashtable = JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().get_0();
                my $inputTypeNameArray = $robotHashtable.keySet_0().toArray_0();
                my $size = $inputTypeNameArray.elems;
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $inputTypeNameString = $inputTypeNameArray[$index];
                    my $inputRobotInterface = $robotHashtable.get_1($inputTypeNameString);
                    $inputRobotInterface.mouseMoveToTarget_1($rectangle);
                    if (($inputRobotInterface.getName_0().compareTo_1(JR.c('org::allbinary::input::automation::robot::TempInputRobotNames').jsget_DX_NAME) == 0)) {
                        $inputRobotInterface.mousePress_1(JR.c('java::awt::event::InputEvent').jsget_BUTTON1_MASK);
                        JR.c('java::lang::Thread').sleep_1(300);
                        $inputRobotInterface.mouseRelease_1(JR.c('java::awt::event::InputEvent').jsget_BUTTON1_MASK);
                        $inputRobotInterface.mousePress_1(JR.c('java::awt::event::InputEvent').jsget_BUTTON2_MASK);
                        JR.c('java::lang::Thread').sleep_1(300);
                        $inputRobotInterface.mouseRelease_1(JR.c('java::awt::event::InputEvent').jsget_BUTTON2_MASK);
                        $inputRobotInterface.mousePress_1(JR.c('java::awt::event::InputEvent').jsget_BUTTON3_MASK);
                        JR.c('java::lang::Thread').sleep_1(300);
                        $inputRobotInterface.mouseRelease_1(JR.c('java::awt::event::InputEvent').jsget_BUTTON3_MASK);
                        $inputRobotInterface.keyPress_1(JR.c('java::awt::event::KeyEvent').jsget_VK_1);
                        JR.c('java::lang::Thread').sleep_1(300);
                        $inputRobotInterface.keyRelease_1(JR.c('java::awt::event::KeyEvent').jsget_VK_1);
                        $inputRobotInterface.keyPress_1(JR.c('java::awt::event::KeyEvent').jsget_VK_2);
                        JR.c('java::lang::Thread').sleep_1(300);
                        $inputRobotInterface.keyRelease_1(JR.c('java::awt::event::KeyEvent').jsget_VK_2);
                        $inputRobotInterface.keyPress_1(JR.c('java::awt::event::KeyEvent').jsget_VK_3);
                        JR.c('java::lang::Thread').sleep_1(300);
                        $inputRobotInterface.keyRelease_1(JR.c('java::awt::event::KeyEvent').jsget_VK_3);
                        $inputRobotInterface.keyPress_1(JR.c('java::awt::event::KeyEvent').jsget_VK_4);
                        JR.c('java::lang::Thread').sleep_1(300);
                        $inputRobotInterface.keyRelease_1(JR.c('java::awt::event::KeyEvent').jsget_VK_4);
                        $inputRobotInterface.keyPress_1(JR.c('java::awt::event::KeyEvent').jsget_VK_F1);
                        JR.c('java::lang::Thread').sleep_1(300);
                        $inputRobotInterface.keyRelease_1(JR.c('java::awt::event::KeyEvent').jsget_VK_F1);
                    }
                }
                }
            }
            JR.inc('LONG', $!jf_index, 1);
            self.getMotionRectanglesVector_0().remove_1($motionRectangles);
            $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ELAPSED) ~ JR.str($timeHelper.getElapsedTNT_0())), self, $!jf_commonStrings.jf_RUN);
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN75940 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75940, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75940;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN75940);
                }
            } }
        }
    }
}


JR.register('org::allbinary::media::image::comparison::motion::TestInputForMotionRectanglesResultsWorker', org::allbinary::media::image::comparison::motion::TestInputForMotionRectanglesResultsWorker);


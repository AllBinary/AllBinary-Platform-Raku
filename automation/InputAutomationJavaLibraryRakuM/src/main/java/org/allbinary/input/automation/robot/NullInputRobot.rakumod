# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::AbstractInputRobot;
need org::allbinary::input::automation::robot::InputRobotInterface;
my $jci_NullInputRobot;
my $jsf_NullInputRobot__LIBRARY_NAME = 'null';
my $jsf_NullInputRobot__NAME = 'NULL';

class org::allbinary::input::automation::robot::NullInputRobot is org::allbinary::input::automation::AbstractInputRobot does org::allbinary::input::automation::robot::InputRobotInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NullInputRobot or org::allbinary::input::automation::robot::NullInputRobot.jclinit; }

    method jclinit() {
        return if $jci_NullInputRobot;
        $jci_NullInputRobot = True;
        org::allbinary::input::automation::AbstractInputRobot.jclinit;
    }
    method jsget_LIBRARY_NAME() is rw { $jci_NullInputRobot or org::allbinary::input::automation::robot::NullInputRobot.jclinit; $jsf_NullInputRobot__LIBRARY_NAME }
    method jsget_NAME() is rw { $jci_NullInputRobot or org::allbinary::input::automation::robot::NullInputRobot.jclinit; $jsf_NullInputRobot__NAME }

    method initFields_NullInputRobot() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NullInputRobot_0() {
        self.jinit_AbstractInputRobot_1(Any);
        self.initFields_NullInputRobot();
        self;
    }
    method getName_0() {
        return $jsf_NullInputRobot__NAME;
    }
    method getHelpSet_0() {
        return Any;
    }
    method getMousePoint_0() {
        return JR.c('org::allbinary::input::automation::PointFactory').getInstance_2(0, 0);
    }
    method keyPress_1($keycode is copy) {
        $!jf_logUtil.putF_3((JR.s('KeyCode: ') ~ JR.str($keycode)), self, 'keyPress');
    }
    method keyRelease_1($keycode is copy) {
        $!jf_logUtil.putF_3((JR.s('KeyCode: ') ~ JR.str($keycode)), self, 'keyRelease');
    }
    method mouseMove_2($x is copy, $y is copy) {
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('X: ') ~ JR.str($x))) ~ JR.s(' Y: '))) ~ JR.str($y)), self, 'mouseMove');
    }
    method mousePress_1($buttons is copy) {
        $!jf_logUtil.putF_3((JR.s('Buttons: ') ~ JR.str($buttons)), self, 'mousePress');
    }
    method mouseRelease_1($buttons is copy) {
        $!jf_logUtil.putF_3((JR.s('Buttons: ') ~ JR.str($buttons)), self, 'mouseRelease');
    }
    method createScreenCapture_1($screenRect is copy) {
        return Any;
    }
    method delay_1($ms is copy) {
    }
    method getAutoDelay_0() {
        return JR.i32(-1);
    }
    method getPixelColor_2($x is copy, $y is copy) {
        return Any;
    }
    method isAutoWaitForIdle_0() {
        return False;
    }
    method mouseWheel_1($wheelAmt is copy) {
    }
    method setAutoDelay_1($ms is copy) {
    }
    method setAutoWaitForIdle_1($isOn is copy) {
    }
    method toString_0() {
        return 'DirectXWindowsInputRobot';
    }
    method waitForIdle_0() {
    }
    method mouseMove_1($point is copy) {
        self.org::allbinary::input::automation::AbstractInputRobot::mouseMove_1($point);
    }
    method mouseMoveToTarget_1($rectangle is copy) {
        self.org::allbinary::input::automation::AbstractInputRobot::mouseMoveToTarget_1($rectangle);
    }
    method mouseMoveToTarget_3($rectangle is copy, $x is copy, $y is copy) {
        self.org::allbinary::input::automation::AbstractInputRobot::mouseMoveToTarget_3($rectangle, $x, $y);
    }
}


JR.register('org::allbinary::input::automation::robot::NullInputRobot', org::allbinary::input::automation::robot::NullInputRobot);


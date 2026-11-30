# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::robot::InputRobotInterface;
my $jci_InputRobot;
my $jsf_InputRobot__NAME = 'Java Robot';

class org::allbinary::input::automation::robot::InputRobot is java::lang::Object does org::allbinary::input::automation::robot::InputRobotInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_robot is rw = Any;

    submethod TWEAK() { $jci_InputRobot or org::allbinary::input::automation::robot::InputRobot.jclinit; }

    method jclinit() {
        return if $jci_InputRobot;
        $jci_InputRobot = True;
    }
    method jsget_NAME() is rw { $jci_InputRobot or org::allbinary::input::automation::robot::InputRobot.jclinit; $jsf_InputRobot__NAME }

    method initFields_InputRobot() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InputRobot_1($graphicsDevice is copy) {
        self.jinit_Object_0();
        self.initFields_InputRobot();
        $!jf_robot = JR.c('org::allbinary::input::automation::robot::Robot').new.jinit_Robot_1($graphicsDevice);
        self;
    }
    method getName_0() {
        return $jsf_InputRobot__NAME;
    }
    method getHelpSet_0() {
        return Any;
    }
    method getMousePoint_0() {
        my $point = JR.c('org::allbinary::input::automation::robot::MouseInfo').getPointerInfo_0().getLocation_0();
        return $point;
    }
    method mouseMoveToTarget_3($rectangle is copy, $x is copy, $y is copy) {
        my $point = JR.c('org::allbinary::input::automation::PointHelper').getCenterPoint_1($rectangle);
        $!jf_robot.mouseMove_2(JR.arith('PLUS', $point.jf_x, $x), JR.arith('PLUS', $point.jf_y, $y));
        my $message = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Moved Mouse To: x: ').appendint_1($point.jf_x).append_1(' y: ').appendint_1($point.jf_y).append_1(' in the middle of: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($rectangle)).toString_0();
        $!jf_logUtil.putF_3($message, self, 'moveMouseToTarget');
    }
    method mouseMove_1($point is copy) {
        self.mouseMove_2($point.jf_x, $point.jf_y);
    }
    multi method mouseMove_2(Int $x is copy, Int $y is copy) {
        $!jf_robot.mouseMove_2($x, $y);
        my $message = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Moved Mouse To: x: ').appendint_1($x).append_1(' y: ').appendint_1($y).toString_0();
        $!jf_logUtil.putF_3($message, self, 'moveMouse');
    }
    method mouseMoveToTarget_1($rectangle is copy) {
        self.mouseMoveToTarget_3($rectangle, 0, 0);
    }
    method createScreenCapture_1($screenRect is copy) {
        return $!jf_robot.createScreenCapture_1($screenRect);
    }
    method delay_1($ms is copy) {
        $!jf_robot.delay_1($ms);
    }
    method getAutoDelay_0() {
        return $!jf_robot.getAutoDelay_0();
    }
    method getPixelColor_2($x is copy, $y is copy) {
        return $!jf_robot.getPixelColor_2($x, $y);
    }
    method isAutoWaitForIdle_0() {
        return $!jf_robot.isAutoWaitForIdle_0();
    }
    method keyPress_1($keycode is copy) {
        $!jf_robot.keyPress_1($keycode);
    }
    method keyRelease_1($keycode is copy) {
        $!jf_robot.keyRelease_1($keycode);
    }
    multi method mouseMove_2($x is copy where { !.defined || JR.instanceOf($_, Int) }, $y is copy where { !.defined || JR.instanceOf($_, Int) }) {
        $!jf_robot.mouseMove_2($x, $y);
    }
    method mousePress_1($buttons is copy) {
        $!jf_robot.mousePress_1($buttons);
    }
    method mouseRelease_1($buttons is copy) {
        $!jf_robot.mouseRelease_1($buttons);
    }
    method mouseWheel_1($wheelAmt is copy) {
        $!jf_robot.mouseWheel_1($wheelAmt);
    }
    method setAutoDelay_1($ms is copy) {
        $!jf_robot.setAutoDelay_1($ms);
    }
    method setAutoWaitForIdle_1($isOn is copy) {
        $!jf_robot.setAutoWaitForIdle_1($isOn);
    }
    method toString_0() {
        return $!jf_robot.toString_0();
    }
    method waitForIdle_0() {
        $!jf_robot.waitForIdle_0();
    }
    method on_0() {
    }
    method off_0() {
    }
}


JR.register('org::allbinary::input::automation::robot::InputRobot', org::allbinary::input::automation::robot::InputRobot);


# Generated Code Do Not Modify
# package org.allbinary.input.automation
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbstractInputRobot;

class org::allbinary::input::automation::AbstractInputRobot is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_helpSet is rw = Any;

    submethod TWEAK() { $jci_AbstractInputRobot or org::allbinary::input::automation::AbstractInputRobot.jclinit; }

    method jclinit() {
        return if $jci_AbstractInputRobot;
        $jci_AbstractInputRobot = True;
    }

    method initFields_AbstractInputRobot() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AbstractInputRobot_1($helpSet is copy) {
        self.jinit_Object_0();
        self.initFields_AbstractInputRobot();
        self.setHelpSet_1($helpSet);
        self;
    }
    method getHelpSet_0() {
        return $!jf_helpSet;
    }
    method mouseMove_1($point is copy) {
        self.mouseMove_2($point.jf_x, $point.jf_y);
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Moved Mouse To: x: ') ~ JR.str($point.jf_x))) ~ JR.s(' y: '))) ~ JR.str($point.jf_y)), self, 'moveMouse');
    }
    method mouseMoveToTarget_3($rectangle is copy, $x is copy, $y is copy) {
        my $point = JR.c('org::allbinary::input::automation::PointHelper').getCenterPoint_1($rectangle);
        self.mouseMove_2(JR.arith('PLUS', $point.jf_x, $x), JR.arith('PLUS', $point.jf_y, $y));
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s((JR.s('Moved Mouse To: x: ') ~ JR.str($point.jf_x))) ~ JR.s(' y: '))) ~ JR.str($point.jf_y))) ~ JR.s(' in the middle of: '))) ~ JR.str($rectangle)), self, 'moveMouseToTarget');
    }
    method mouseMoveToTarget_1($rectangle is copy) {
        self.mouseMoveToTarget_3($rectangle, 0, 0);
    }
    method mouseMove_2($x is copy, $y is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setHelpSet_1($helpSet is copy) {
        $!jf_helpSet = $helpSet;
    }
}


JR.register('org::allbinary::input::automation::AbstractInputRobot', org::allbinary::input::automation::AbstractInputRobot);


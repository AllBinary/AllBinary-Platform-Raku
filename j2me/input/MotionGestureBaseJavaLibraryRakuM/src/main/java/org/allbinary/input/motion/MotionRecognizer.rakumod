# Generated Code Do Not Modify
# package org.allbinary.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_MotionRecognizer;

class org::allbinary::input::motion::MotionRecognizer is java::lang::Object {

    submethod TWEAK() { $jci_MotionRecognizer or org::allbinary::input::motion::MotionRecognizer.jclinit; }

    method jclinit() {
        return if $jci_MotionRecognizer;
        $jci_MotionRecognizer = True;
    }

    method initFields_MotionRecognizer() {
        self;
    }

    method jinit_MotionRecognizer_0() {
        self.jinit_Object_0();
        self.initFields_MotionRecognizer();
        self;
    }
    method processStartMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
    }
    method processEndMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
    }
    method processDraggedMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
    }
}


JR.register('org::allbinary::input::motion::MotionRecognizer', org::allbinary::input::motion::MotionRecognizer);


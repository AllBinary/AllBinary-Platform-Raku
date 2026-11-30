# Generated Code Do Not Modify
# package org.allbinary.input.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::MotionRecognizer;
my $jci_OnlyTouchButtonRecognizer;

class org::allbinary::input::motion::OnlyTouchButtonRecognizer is org::allbinary::input::motion::MotionRecognizer {
    has $.jf_touchButtonRecognizer is rw = Any;
    has $.jf_touchButtonProcessing is rw = False;

    submethod TWEAK() { $jci_OnlyTouchButtonRecognizer or org::allbinary::input::motion::OnlyTouchButtonRecognizer.jclinit; }

    method jclinit() {
        return if $jci_OnlyTouchButtonRecognizer;
        $jci_OnlyTouchButtonRecognizer = True;
        org::allbinary::input::motion::MotionRecognizer.jclinit;
    }

    method initFields_OnlyTouchButtonRecognizer() {
        $!jf_touchButtonProcessing = False;
        self;
    }
    method jinit_OnlyTouchButtonRecognizer_0() {
        self.jinit_MotionRecognizer_0();
        self.initFields_OnlyTouchButtonRecognizer();
        $!jf_touchButtonRecognizer = JR.c('org::allbinary::input::motion::button::TouchButtonRecognizer').new.jinit_TouchButtonRecognizer_0();
        self;
    }
    method processStartMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
        if ($!jf_touchButtonRecognizer.pressTouchButtonInput_3($x, $y, $deviceId)) {
            $!jf_touchButtonProcessing = True;
        }
    }
    method processEndMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
        if ($!jf_touchButtonProcessing) {
            $!jf_touchButtonProcessing = False;
        }
        if ($!jf_touchButtonRecognizer.releaseTouchButtonInput_3($x, $y, $deviceId)) {
            return;
        }
    }
    method processDraggedMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
        if ($!jf_touchButtonProcessing) {
            $!jf_touchButtonRecognizer.pressTouchButtonInput_3($x, $y, $deviceId);
        }
    }
}


JR.register('org::allbinary::input::motion::OnlyTouchButtonRecognizer', org::allbinary::input::motion::OnlyTouchButtonRecognizer);


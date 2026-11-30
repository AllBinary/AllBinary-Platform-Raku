# Generated Code Do Not Modify
# package org.allbinary.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllMotionRecognizer;
my $jsf_AllMotionRecognizer__index = 0;

class org::allbinary::input::motion::AllMotionRecognizer is java::lang::Object {
    has $.jf_id is rw = 0;

    submethod TWEAK() { $jci_AllMotionRecognizer or org::allbinary::input::motion::AllMotionRecognizer.jclinit; }

    method jclinit() {
        return if $jci_AllMotionRecognizer;
        $jci_AllMotionRecognizer = True;
    }
    method jsget_index() is rw { $jci_AllMotionRecognizer or org::allbinary::input::motion::AllMotionRecognizer.jclinit; $jsf_AllMotionRecognizer__index }

    method initFields_AllMotionRecognizer() {
        self;
    }
    method jinit_AllMotionRecognizer_0() {
        self.jinit_Object_0();
        self.initFields_AllMotionRecognizer();
        $!jf_id = JR.postInc('INT', $jsf_AllMotionRecognizer__index, 1);
        self;
    }
    method processStartMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
    }
    method processEndMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
    }
    method processDraggedMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
    }
    method processMovedMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
    }
    method processScrolledMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
    }
    method getId_0() {
        return $!jf_id;
    }
}


JR.register('org::allbinary::input::motion::AllMotionRecognizer', org::allbinary::input::motion::AllMotionRecognizer);


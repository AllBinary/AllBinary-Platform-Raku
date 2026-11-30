# Generated Code Do Not Modify
# package org.allbinary.input.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::MotionRecognizer;
my $jci_GestureOnlyMotionRecognizer;
my $jsf_GestureOnlyMotionRecognizer__index = 0;
my $jsf_GestureOnlyMotionRecognizer__pointCircularPool = Any;

class org::allbinary::input::motion::GestureOnlyMotionRecognizer is org::allbinary::input::motion::MotionRecognizer {
    has $.jf_motionGestureRecognizer is rw = Any;
    has $.jf_id is rw = 0;

    submethod TWEAK() { $jci_GestureOnlyMotionRecognizer or org::allbinary::input::motion::GestureOnlyMotionRecognizer.jclinit; }

    method jclinit() {
        return if $jci_GestureOnlyMotionRecognizer;
        $jci_GestureOnlyMotionRecognizer = True;
        org::allbinary::input::motion::MotionRecognizer.jclinit;
        $jsf_GestureOnlyMotionRecognizer__pointCircularPool = JR.c('org::allbinary::graphics::GPointCircularPool').new.jinit_GPointCircularPool_1(40);
    }
    method jsget_index() is rw { $jci_GestureOnlyMotionRecognizer or org::allbinary::input::motion::GestureOnlyMotionRecognizer.jclinit; $jsf_GestureOnlyMotionRecognizer__index }
    method jsget_pointCircularPool() is rw { $jci_GestureOnlyMotionRecognizer or org::allbinary::input::motion::GestureOnlyMotionRecognizer.jclinit; $jsf_GestureOnlyMotionRecognizer__pointCircularPool }

    method initFields_GestureOnlyMotionRecognizer() {
        self;
    }
    method jinit_GestureOnlyMotionRecognizer_0() {
        self.jinit_MotionRecognizer_0();
        self.initFields_GestureOnlyMotionRecognizer();
        $!jf_id = JR.postInc('INT', $jsf_GestureOnlyMotionRecognizer__index, 1);
        $!jf_motionGestureRecognizer = JR.c('org::allbinary::input::motion::gesture::MotionGestureRecognizer').new.jinit_MotionGestureRecognizer_1($!jf_id);
        self;
    }
    method processStartMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
        my $point = $jsf_GestureOnlyMotionRecognizer__pointCircularPool.getNextInstance_0();
        $point.setX_1($x);
        $point.setY_1($y);
        $!jf_motionGestureRecognizer.processPressedMotionEvent_3($point, $deviceId, $modifiers);
    }
    method processEndMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
        my $point = $jsf_GestureOnlyMotionRecognizer__pointCircularPool.getNextInstance_0();
        $point.setX_1($x);
        $point.setY_1($y);
        $!jf_motionGestureRecognizer.processReleasedMotionEvent_3($point, $deviceId, $modifiers);
    }
    method processDraggedMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
        my $point = $jsf_GestureOnlyMotionRecognizer__pointCircularPool.getNextInstance_0();
        $point.setX_1($x);
        $point.setY_1($y);
        $!jf_motionGestureRecognizer.processDraggedMotionEvent_3($point, $deviceId, $modifiers);
    }
}


JR.register('org::allbinary::input::motion::GestureOnlyMotionRecognizer', org::allbinary::input::motion::GestureOnlyMotionRecognizer);


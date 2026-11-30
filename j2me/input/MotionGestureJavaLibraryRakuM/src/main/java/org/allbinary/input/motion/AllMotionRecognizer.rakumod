# Generated Code Do Not Modify
# package org.allbinary.input.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::MotionRecognizer;
my $jci_AllMotionRecognizer;
my $jsf_AllMotionRecognizer__index = 0;
my $jsf_AllMotionRecognizer__pointCircularPool = Any;

class org::allbinary::input::motion::AllMotionRecognizer is org::allbinary::input::motion::MotionRecognizer {
    has $.jf_logUtil is rw = Any;
    has $.jf_motionGestureRecognizer is rw = Any;
    has $.jf_touchButtonProcessing is rw = False;
    has $.jf_touchButtonRecognizer is rw = Any;
    has $.jf_id is rw = 0;
    has $.jf_lastX is rw = 0;
    has $.jf_lastY is rw = 0;

    submethod TWEAK() { $jci_AllMotionRecognizer or org::allbinary::input::motion::AllMotionRecognizer.jclinit; }

    method jclinit() {
        return if $jci_AllMotionRecognizer;
        $jci_AllMotionRecognizer = True;
        org::allbinary::input::motion::MotionRecognizer.jclinit;
        $jsf_AllMotionRecognizer__pointCircularPool = JR.c('org::allbinary::graphics::GPointCircularPool').new.jinit_GPointCircularPool_1(40);
    }
    method jsget_index() is rw { $jci_AllMotionRecognizer or org::allbinary::input::motion::AllMotionRecognizer.jclinit; $jsf_AllMotionRecognizer__index }
    method jsget_pointCircularPool() is rw { $jci_AllMotionRecognizer or org::allbinary::input::motion::AllMotionRecognizer.jclinit; $jsf_AllMotionRecognizer__pointCircularPool }

    method initFields_AllMotionRecognizer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_touchButtonProcessing = False;
        self;
    }
    method jinit_AllMotionRecognizer_0() {
        self.jinit_MotionRecognizer_0();
        self.initFields_AllMotionRecognizer();
        $!jf_id = JR.postInc('INT', $jsf_AllMotionRecognizer__index, 1);
        $!jf_motionGestureRecognizer = JR.c('org::allbinary::input::motion::gesture::MotionGestureRecognizer').new.jinit_MotionGestureRecognizer_1($!jf_id);
        $!jf_touchButtonRecognizer = JR.c('org::allbinary::input::motion::button::TouchButtonRecognizer').new.jinit_TouchButtonRecognizer_0();
        self;
    }
    method processStartMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
        if ($!jf_touchButtonRecognizer.pressTouchButtonInput_3($x, $y, $deviceId)) {
            $!jf_touchButtonProcessing = True;
        }
        if ((!$!jf_touchButtonProcessing)) {
            my $point = $jsf_AllMotionRecognizer__pointCircularPool.getNextInstance_0();
            $point.setX_1($x);
            $point.setY_1($y);
            $!jf_motionGestureRecognizer.processPressedMotionEvent_3($point, $deviceId, $modifiers);
        }
    }
    method processEndMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
        if ($!jf_touchButtonRecognizer.releaseTouchButtonInput_3($x, $y, $deviceId)) {
        }
        if ((!$!jf_touchButtonProcessing)) {
            my $point = $jsf_AllMotionRecognizer__pointCircularPool.getNextInstance_0();
            $point.setX_1($x);
            $point.setY_1($y);
            $!jf_motionGestureRecognizer.processReleasedMotionEvent_3($point, $deviceId, $modifiers);
        }
        if ($!jf_touchButtonProcessing) {
            $!jf_touchButtonProcessing = False;
        }
    }
    method processDraggedMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
        if ($!jf_touchButtonProcessing) {
            $!jf_touchButtonRecognizer.pressTouchButtonInput_3($x, $y, $deviceId);
        }
        if ((!$!jf_touchButtonProcessing)) {
            my $point = $jsf_AllMotionRecognizer__pointCircularPool.getNextInstance_0();
            $point.setX_1($x);
            $point.setY_1($y);
            $!jf_motionGestureRecognizer.processDraggedMotionEvent_3($point, $deviceId, $modifiers);
        }
    }
    method processMovedMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
        if ((($x != $!jf_lastX) || ($y != $!jf_lastY))) {
            $!jf_lastX = $x;
            $!jf_lastY = $y;
            my $point = $jsf_AllMotionRecognizer__pointCircularPool.getNextInstance_0();
            $point.setX_1($x);
            $point.setY_1($y);
            $!jf_motionGestureRecognizer.processMovedMotionEvent_3($point, $deviceId, $modifiers);
        }
    }
    method processScrolledMotionEvent_4($x is copy, $y is copy, $deviceId is copy, $modifiers is copy) {
        my $point = $jsf_AllMotionRecognizer__pointCircularPool.getNextInstance_0();
        $point.setX_1($x);
        $point.setY_1($y);
        $!jf_motionGestureRecognizer.processScrolledMotionEvent_3($point, $deviceId, $modifiers);
    }
    method getMotionGestureRecognizer_0() {
        return $!jf_motionGestureRecognizer;
    }
}


JR.register('org::allbinary::input::motion::AllMotionRecognizer', org::allbinary::input::motion::AllMotionRecognizer);


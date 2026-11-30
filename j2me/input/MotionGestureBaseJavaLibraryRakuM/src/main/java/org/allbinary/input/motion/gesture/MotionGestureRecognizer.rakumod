# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture
use v6.d;
need JR;
need java::lang::Object;
my $jci_MotionGestureRecognizer;

class org::allbinary::input::motion::gesture::MotionGestureRecognizer is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_j2seMath is rw = Any;
    has $.jf_origin is rw = Any;
    has $.jf_previous is rw = Any;
    has $.jf_intermediate is rw = Any;
    has $.jf_line is rw = Any;
    has $.jf_motionGesturesHandler is rw = Any;
    has $.jf_movedMotionGesturesHandler is rw = Any;
    has $.jf_scrolledMotionGesturesHandler is rw = Any;
    has $.jf_motionEventCircularPool is rw = Any;

    submethod TWEAK() { $jci_MotionGestureRecognizer or org::allbinary::input::motion::gesture::MotionGestureRecognizer.jclinit; }

    method jclinit() {
        return if $jci_MotionGestureRecognizer;
        $jci_MotionGestureRecognizer = True;
    }

    method initFields_MotionGestureRecognizer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_j2seMath = JR.c('org::allbinary::logic::math::J2SEMath').getInstance_0();
        $!jf_origin = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO;
        $!jf_previous = $!jf_origin;
        $!jf_intermediate = $!jf_origin;
        $!jf_line = JR.c('org::allbinary::graphics::Line').new.jinit_Line_2($!jf_origin, $!jf_origin);
        self;
    }
    method jinit_MotionGestureRecognizer_1($id is copy) {
        self.jinit_Object_0();
        self.initFields_MotionGestureRecognizer();
        $!jf_motionEventCircularPool = JR.c('org::allbinary::input::motion::gesture::observer::MotionEventCircularPool').createPool_1($id);
        my $motionGesturesHandler = JR.c('org::allbinary::logic::util::event::handler::BasicEventHandler').new.jinit_BasicEventHandler_0();
        my $movedMotionGesturesHandler = $motionGesturesHandler;
        my $scrolledMotionGesturesHandler = $motionGesturesHandler;
        {
            $motionGesturesHandler = JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').getInstance_0();
            $movedMotionGesturesHandler = JR.c('org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler').getInstance_0();
            $scrolledMotionGesturesHandler = JR.c('org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler').getInstance_0();
            CATCH { default {
                my $jcaughtN70081 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70081, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70081;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN70081);
                }
            } }
        }
        $!jf_motionGesturesHandler = $motionGesturesHandler;
        $!jf_movedMotionGesturesHandler = $movedMotionGesturesHandler;
        $!jf_scrolledMotionGesturesHandler = $scrolledMotionGesturesHandler;
        self;
    }
    method processPressedMotionEvent_3($current is copy, $deviceId is copy, $button is copy) {
        $!jf_intermediate = $!jf_origin;
        $!jf_previous = $!jf_origin;
        my $event = $!jf_motionEventCircularPool.getInstance_1(JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_PRESSED);
        $event.setPreviousPoint_1($!jf_previous);
        $event.setCurrentPoint_1($current);
        $!jf_motionGesturesHandler.fireEvent_1($event);
        return True;
    }
    method processReleasedMotionEvent_3($current is copy, $deviceId is copy, $button is copy) {
        my $event = $!jf_motionEventCircularPool.getInstance_1(JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_RELEASED);
        $event.setPreviousPoint_1($!jf_previous);
        $event.setCurrentPoint_1($current);
        $!jf_motionGesturesHandler.fireEvent_1($event);
        return True;
    }
    method processDraggedMotionEvent_3($current is copy, $deviceId is copy, $buttonMask is copy) {
        if (((JR.same($!jf_previous, $!jf_origin)) || (JR.same($!jf_intermediate, $!jf_origin)))) {
            $!jf_previous = $current;
            $!jf_intermediate = $current;
            return;
        }
        $!jf_line.setP1_1($!jf_previous);
        $!jf_line.setP2_1($current);
        my $minimumMotionGesture = JR.c('org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory').getInstance_0().getMinimumMotionGesture_0();
        if ((($!jf_j2seMath.abs_1(JR.f32($!jf_line.getDeltaX_0())) < $minimumMotionGesture) && ($!jf_j2seMath.abs_1(JR.f32($!jf_line.getDeltaY_0())) < $minimumMotionGesture))) {
            $!jf_intermediate = $current;
            return;
        }
        my $gradient = $!jf_line.getGradient_0();
        my $absGradient = JR.d($!jf_j2seMath.abs_1(JR.f32($gradient)));
        my $conf = JR.c('org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory').getInstance_0();
        my $touchMotionGestureFactory = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0();
        my $newMotionGesture = $touchMotionGestureFactory.jf_NO_MOTION;
        my $diagonalToleranceHigher = 12.0e0;
        my $diagonalToleranceLower = 12.0e0;
        if ($conf.isDiagonalMotionGestureAllowed_0()) {
            $diagonalToleranceHigher = JR.d((JR.i32(90 - $conf.getDiagonalTolerance_0())));
            $diagonalToleranceLower = JR.d($conf.getDiagonalTolerance_0());
        }
        if (($absGradient > JR.c('java::lang::Math').tan_1(JR.c('java::lang::Math').toRadians_1($diagonalToleranceHigher)))) {
            if (($!jf_line.getDeltaY_0() > 0.0e0)) {
                $newMotionGesture = $touchMotionGestureFactory.jf_UP;
            } else {
                $newMotionGesture = $touchMotionGestureFactory.jf_DOWN;
            }
        } else {
            if (($absGradient < JR.c('java::lang::Math').tan_1(JR.c('java::lang::Math').toRadians_1($diagonalToleranceLower)))) {
                if (($!jf_line.getDeltaX_0() > 0.0e0)) {
                    $newMotionGesture = $touchMotionGestureFactory.jf_LEFT;
                } else {
                    $newMotionGesture = $touchMotionGestureFactory.jf_RIGHT;
                }
            } else {
                if (($gradient > 0.0e0)) {
                    if (($!jf_line.getDeltaX_0() > 0.0e0)) {
                        $newMotionGesture = $touchMotionGestureFactory.jf_DIAGONAL_UP_LEFT;
                    } else {
                        $newMotionGesture = $touchMotionGestureFactory.jf_DIAGONAL_DOWN_RIGHT;
                    }
                } else {
                    if (($!jf_line.getDeltaX_0() > 0.0e0)) {
                        $newMotionGesture = $touchMotionGestureFactory.jf_DIAGONAL_DOWN_LEFT;
                    } else {
                        $newMotionGesture = $touchMotionGestureFactory.jf_DIAGONAL_UP_RIGHT;
                    }
                }
            }
        }
        $!jf_previous = $current;
        $!jf_intermediate = $current;
        my $event = $!jf_motionEventCircularPool.getInstance_1($newMotionGesture);
        $event.setPreviousPoint_1($!jf_previous);
        $event.setCurrentPoint_1($current);
        $!jf_motionGesturesHandler.fireEvent_1($event);
        return;
    }
    method processMovedMotionEvent_3($current is copy, $deviceId is copy, $button is copy) {
        my $event = $!jf_motionEventCircularPool.getInstance_1(JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_NO_MOTION);
        $event.setPreviousPoint_1($!jf_previous);
        $event.setCurrentPoint_1($current);
        $!jf_movedMotionGesturesHandler.fireEvent_1($event);
        return True;
    }
    method processScrolledMotionEvent_3($current is copy, $deviceId is copy, $button is copy) {
        my $touchMotionGestureFactory = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0();
        my $newMotionGesture = $touchMotionGestureFactory.jf_NO_MOTION;
        if (($button > 0)) {
            $newMotionGesture = $touchMotionGestureFactory.jf_SCROLL_UP;
        } elsif (($button < 0)) {
            $newMotionGesture = $touchMotionGestureFactory.jf_SCROLL_DOWN;
        }
        my $event = $!jf_motionEventCircularPool.getInstance_1($newMotionGesture);
        $event.setPreviousPoint_1($!jf_previous);
        $event.setCurrentPoint_1($current);
        $!jf_scrolledMotionGesturesHandler.fireEvent_1($event);
        return True;
    }
    method getMotionGesturesHandler_0() {
        return $!jf_motionGesturesHandler;
    }
}


JR.register('org::allbinary::input::motion::gesture::MotionGestureRecognizer', org::allbinary::input::motion::gesture::MotionGestureRecognizer);


# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture
use v6.d;
need JR;
need java::lang::Object;
my $jci_MirrorMotionGestureEventUtil;
my $jsf_MirrorMotionGestureEventUtil__instance = Any;

class org::allbinary::input::motion::gesture::MirrorMotionGestureEventUtil is java::lang::Object {
    has $.jf_motionEventCircularPool is rw = Any;

    submethod TWEAK() { $jci_MirrorMotionGestureEventUtil or org::allbinary::input::motion::gesture::MirrorMotionGestureEventUtil.jclinit; }

    method jclinit() {
        return if $jci_MirrorMotionGestureEventUtil;
        $jci_MirrorMotionGestureEventUtil = True;
        $jsf_MirrorMotionGestureEventUtil__instance = JR.c('org::allbinary::input::motion::gesture::MirrorMotionGestureEventUtil').new.jinit_MirrorMotionGestureEventUtil_0();
    }
    method jsget_instance() is rw { $jci_MirrorMotionGestureEventUtil or org::allbinary::input::motion::gesture::MirrorMotionGestureEventUtil.jclinit; $jsf_MirrorMotionGestureEventUtil__instance }

    method initFields_MirrorMotionGestureEventUtil() {
        self;
    }
    method jinit_MirrorMotionGestureEventUtil_0() {
        self.jinit_Object_0();
        self.initFields_MirrorMotionGestureEventUtil();
        $!jf_motionEventCircularPool = JR.c('org::allbinary::input::motion::gesture::observer::MotionEventCircularPool').createPool_1(JR.c('java::lang::Integer').jsget_MAX_VALUE);
        self;
    }
    method mirrorVerticle_2($motionGestureEvent is copy, $halfWidth is copy) {
        my $event = $!jf_motionEventCircularPool.getInstance_1($motionGestureEvent.getMotionGesture_0());
        my $previousNewX = self.getNewX_2($motionGestureEvent.getPreviousPoint_0().getX_0(), $halfWidth);
        my $currentNewX = self.getNewX_2($motionGestureEvent.getCurrentPoint_0().getX_0(), $halfWidth);
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        my $mirroredPreviousPoint = $pointFactory.createXY_2($previousNewX, $motionGestureEvent.getPreviousPoint_0().getY_0());
        my $mirroredCurrentPoint = $pointFactory.createXY_2($currentNewX, $motionGestureEvent.getCurrentPoint_0().getY_0());
        $event.setPreviousPoint_1($mirroredPreviousPoint);
        $event.setCurrentPoint_1($mirroredCurrentPoint);
        return $event;
    }
    method getNewX_2($x is copy, $halfWidth is copy) {
        my $newX = 0;
        if (($x > $halfWidth)) {
            $newX = JR.i32($halfWidth - (JR.i32($x - $halfWidth)));
        } else {
            $newX = JR.i32($halfWidth + (JR.i32($halfWidth - $x)));
        }
        return $newX;
    }
    method getInstance_0() {
        $jci_MirrorMotionGestureEventUtil or org::allbinary::input::motion::gesture::MirrorMotionGestureEventUtil.jclinit;
        return $jsf_MirrorMotionGestureEventUtil__instance;
    }
}


JR.register('org::allbinary::input::motion::gesture::MirrorMotionGestureEventUtil', org::allbinary::input::motion::gesture::MirrorMotionGestureEventUtil);


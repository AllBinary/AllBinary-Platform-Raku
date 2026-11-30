# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener;
my $jci_MotionGestureEventListener;

role org::allbinary::input::motion::gesture::observer::MotionGestureEventListener does org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener {
}

class org::allbinary::input::motion::gesture::observer::MotionGestureEventListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_MotionGestureEventListener;
        $jci_MotionGestureEventListener = True;
    }
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::input::motion::gesture::observer::MotionGestureEventListener', org::allbinary::input::motion::gesture::observer::MotionGestureEventListener);
JR.register('org::allbinary::input::motion::gesture::observer::MotionGestureEventListener_jstatics', org::allbinary::input::motion::gesture::observer::MotionGestureEventListener_jstatics);
#jdeclare: onPressedMotionGestureEvent_1 onUpMotionGestureEvent_1 onDownMotionGestureEvent_1 onLeftMotionGestureEvent_1 onRightMotionGestureEvent_1 onDiagonalDownRightMotionGestureEvent_1 onDiagonalDownLeftMotionGestureEvent_1 onDiagonalUpRightMotionGestureEvent_1 onDiagonalUpLeftMotionGestureEvent_1 released_1


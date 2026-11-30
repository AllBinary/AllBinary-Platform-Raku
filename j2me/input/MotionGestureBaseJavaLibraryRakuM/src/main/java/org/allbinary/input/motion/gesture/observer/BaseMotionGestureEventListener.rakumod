# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_BaseMotionGestureEventListener;

role org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BaseMotionGestureEventListener;
        $jci_BaseMotionGestureEventListener = True;
    }
    
    
}


JR.register('org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener', org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener);
JR.register('org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener_jstatics', org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener_jstatics);
#jdeclare: onMotionGestureEvent_1 onScrolledMotionGestureEvent_1


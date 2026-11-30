# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_MovedMotionGesturesHandler;
my $jsf_MovedMotionGesturesHandler__SINGLETON = Any;

class org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_MovedMotionGesturesHandler or org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler.jclinit; }

    method jclinit() {
        return if $jci_MovedMotionGesturesHandler;
        $jci_MovedMotionGesturesHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_MovedMotionGesturesHandler__SINGLETON = JR.c('org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler').new.jinit_MovedMotionGesturesHandler_0();
    }
    method jsget_SINGLETON() is rw { $jci_MovedMotionGesturesHandler or org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler.jclinit; $jsf_MovedMotionGesturesHandler__SINGLETON }

    method initFields_MovedMotionGesturesHandler() {
        self;
    }
    method getInstance_0() {
        $jci_MovedMotionGesturesHandler or org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler.jclinit;
        return $jsf_MovedMotionGesturesHandler__SINGLETON;
    }
    method jinit_MovedMotionGesturesHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_MovedMotionGesturesHandler();
        self;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $baseMotionGestureEventListener = $eventListenerInterface;
        $baseMotionGestureEventListener.onMotionGestureEvent_1($eventObject);
    }
}


JR.register('org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler', org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler);


# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_BasicMotionGesturesHandler;
my $jsf_BasicMotionGesturesHandler__SINGLETON = Any;

class org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_BasicMotionGesturesHandler or org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler.jclinit; }

    method jclinit() {
        return if $jci_BasicMotionGesturesHandler;
        $jci_BasicMotionGesturesHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_BasicMotionGesturesHandler__SINGLETON = JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').new.jinit_BasicMotionGesturesHandler_0();
    }
    method jsget_SINGLETON() is rw { $jci_BasicMotionGesturesHandler or org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler.jclinit; $jsf_BasicMotionGesturesHandler__SINGLETON }

    method initFields_BasicMotionGesturesHandler() {
        self;
    }
    method getInstance_0() {
        $jci_BasicMotionGesturesHandler or org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler.jclinit;
        return $jsf_BasicMotionGesturesHandler__SINGLETON;
    }
    method jinit_BasicMotionGesturesHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_BasicMotionGesturesHandler();
        self;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $baseMotionGestureEventListener = $eventListenerInterface;
        $baseMotionGestureEventListener.onMotionGestureEvent_1($eventObject);
    }
}


JR.register('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler', org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler);


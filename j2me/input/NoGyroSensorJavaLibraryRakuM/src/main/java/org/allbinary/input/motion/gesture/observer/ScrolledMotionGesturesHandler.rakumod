# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_ScrolledMotionGesturesHandler;
my $jsf_ScrolledMotionGesturesHandler__SINGLETON = Any;

class org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_ScrolledMotionGesturesHandler or org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler.jclinit; }

    method jclinit() {
        return if $jci_ScrolledMotionGesturesHandler;
        $jci_ScrolledMotionGesturesHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_ScrolledMotionGesturesHandler__SINGLETON = JR.c('org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler').new.jinit_ScrolledMotionGesturesHandler_0();
    }
    method jsget_SINGLETON() is rw { $jci_ScrolledMotionGesturesHandler or org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler.jclinit; $jsf_ScrolledMotionGesturesHandler__SINGLETON }

    method initFields_ScrolledMotionGesturesHandler() {
        self;
    }
    method getInstance_0() {
        $jci_ScrolledMotionGesturesHandler or org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler.jclinit;
        return $jsf_ScrolledMotionGesturesHandler__SINGLETON;
    }
    method jinit_ScrolledMotionGesturesHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_ScrolledMotionGesturesHandler();
        self;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $baseMotionGestureEventListener = $eventListenerInterface;
        $baseMotionGestureEventListener.onScrolledMotionGestureEvent_1($eventObject);
    }
}


JR.register('org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler', org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler);


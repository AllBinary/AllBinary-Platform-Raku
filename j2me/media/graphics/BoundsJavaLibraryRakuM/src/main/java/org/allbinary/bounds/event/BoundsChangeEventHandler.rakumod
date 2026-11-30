# Generated Code Do Not Modify
# package org.allbinary.bounds.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_BoundsChangeEventHandler;
my $jsf_BoundsChangeEventHandler__SINGLETON = Any;

class org::allbinary::bounds::event::BoundsChangeEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_BoundsChangeEventHandler or org::allbinary::bounds::event::BoundsChangeEventHandler.jclinit; }

    method jclinit() {
        return if $jci_BoundsChangeEventHandler;
        $jci_BoundsChangeEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_BoundsChangeEventHandler__SINGLETON = JR.c('org::allbinary::bounds::event::BoundsChangeEventHandler').new.jinit_BoundsChangeEventHandler_0();
    }
    method jsget_SINGLETON() is rw { $jci_BoundsChangeEventHandler or org::allbinary::bounds::event::BoundsChangeEventHandler.jclinit; $jsf_BoundsChangeEventHandler__SINGLETON }

    method initFields_BoundsChangeEventHandler() {
        self;
    }
    method jinit_BoundsChangeEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_BoundsChangeEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_BoundsChangeEventHandler or org::allbinary::bounds::event::BoundsChangeEventHandler.jclinit;
        return $jsf_BoundsChangeEventHandler__SINGLETON;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $boundsChangeEventListener = $eventListenerInterface;
        $boundsChangeEventListener.onBoundsChangeEvent_1($eventObject);
    }
}


JR.register('org::allbinary::bounds::event::BoundsChangeEventHandler', org::allbinary::bounds::event::BoundsChangeEventHandler);


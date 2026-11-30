# Generated Code Do Not Modify
# package org.allbinary.game.tracking
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_TrackingEventHandler;
my $jsf_TrackingEventHandler__instance = Any;

class org::allbinary::game::tracking::TrackingEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_TrackingEventHandler or org::allbinary::game::tracking::TrackingEventHandler.jclinit; }

    method jclinit() {
        return if $jci_TrackingEventHandler;
        $jci_TrackingEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_TrackingEventHandler__instance = JR.c('org::allbinary::game::tracking::TrackingEventHandler').new.jinit_TrackingEventHandler_0();
    }
    method jsget_instance() is rw { $jci_TrackingEventHandler or org::allbinary::game::tracking::TrackingEventHandler.jclinit; $jsf_TrackingEventHandler__instance }

    method initFields_TrackingEventHandler() {
        self;
    }
    method getInstance_0() {
        $jci_TrackingEventHandler or org::allbinary::game::tracking::TrackingEventHandler.jclinit;
        return $jsf_TrackingEventHandler__instance;
    }
    method jinit_TrackingEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_TrackingEventHandler();
        self;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $trackingEventListenerInterface = $eventListenerInterface;
        $trackingEventListenerInterface.onMovement_1($eventObject);
    }
}


JR.register('org::allbinary::game::tracking::TrackingEventHandler', org::allbinary::game::tracking::TrackingEventHandler);


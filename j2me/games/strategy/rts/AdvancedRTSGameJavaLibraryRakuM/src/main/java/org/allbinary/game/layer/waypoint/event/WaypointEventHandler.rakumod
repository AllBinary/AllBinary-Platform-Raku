# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_WaypointEventHandler;

class org::allbinary::game::layer::waypoint::event::WaypointEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_WaypointEventHandler or org::allbinary::game::layer::waypoint::event::WaypointEventHandler.jclinit; }

    method jclinit() {
        return if $jci_WaypointEventHandler;
        $jci_WaypointEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
    }

    method initFields_WaypointEventHandler() {
        self;
    }
    method jinit_WaypointEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_WaypointEventHandler();
        self;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $waypointEventListenerInterface = ($eventListenerInterface);
        $waypointEventListenerInterface.onWaypointEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::layer::waypoint::event::WaypointEventHandler', org::allbinary::game::layer::waypoint::event::WaypointEventHandler);


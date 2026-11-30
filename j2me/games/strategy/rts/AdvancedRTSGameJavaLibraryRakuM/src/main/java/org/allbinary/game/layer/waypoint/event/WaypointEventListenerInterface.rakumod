# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_WaypointEventListenerInterface;

role org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_WaypointEventListenerInterface;
        $jci_WaypointEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface', org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface);
JR.register('org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface_jstatics', org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface_jstatics);
#jdeclare: onWaypointEvent_1


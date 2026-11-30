# Generated Code Do Not Modify
# package org.allbinary.game.layer.building.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_BuildingEventListenerInterface;

role org::allbinary::game::layer::building::event::BuildingEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::layer::building::event::BuildingEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BuildingEventListenerInterface;
        $jci_BuildingEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::layer::building::event::BuildingEventListenerInterface', org::allbinary::game::layer::building::event::BuildingEventListenerInterface);
JR.register('org::allbinary::game::layer::building::event::BuildingEventListenerInterface_jstatics', org::allbinary::game::layer::building::event::BuildingEventListenerInterface_jstatics);
#jdeclare: onBuildingEvent_1


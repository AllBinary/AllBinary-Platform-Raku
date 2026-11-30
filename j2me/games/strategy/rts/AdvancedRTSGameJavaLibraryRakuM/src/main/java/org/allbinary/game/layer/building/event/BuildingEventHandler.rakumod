# Generated Code Do Not Modify
# package org.allbinary.game.layer.building.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_BuildingEventHandler;
my $jsf_BuildingEventHandler__eventHandler = Any;

class org::allbinary::game::layer::building::event::BuildingEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_BuildingEventHandler or org::allbinary::game::layer::building::event::BuildingEventHandler.jclinit; }

    method jclinit() {
        return if $jci_BuildingEventHandler;
        $jci_BuildingEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_BuildingEventHandler__eventHandler = JR.c('org::allbinary::game::layer::building::event::BuildingEventHandler').new.jinit_BuildingEventHandler_0();
    }
    method jsget_eventHandler() is rw { $jci_BuildingEventHandler or org::allbinary::game::layer::building::event::BuildingEventHandler.jclinit; $jsf_BuildingEventHandler__eventHandler }

    method initFields_BuildingEventHandler() {
        self;
    }
    method jinit_BuildingEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_BuildingEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_BuildingEventHandler or org::allbinary::game::layer::building::event::BuildingEventHandler.jclinit;
        return $jsf_BuildingEventHandler__eventHandler;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $buildingEventListenerInterface = ($eventListenerInterface);
        $buildingEventListenerInterface.onBuildingEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::layer::building::event::BuildingEventHandler', org::allbinary::game::layer::building::event::BuildingEventHandler);


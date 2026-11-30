# Generated Code Do Not Modify
# package org.allbinary.game.layer.building.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_LocalPlayerBuildingEventHandler;
my $jsf_LocalPlayerBuildingEventHandler__eventHandler = Any;

class org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_LocalPlayerBuildingEventHandler or org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler.jclinit; }

    method jclinit() {
        return if $jci_LocalPlayerBuildingEventHandler;
        $jci_LocalPlayerBuildingEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_LocalPlayerBuildingEventHandler__eventHandler = JR.c('org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler').new.jinit_LocalPlayerBuildingEventHandler_0();
    }
    method jsget_eventHandler() is rw { $jci_LocalPlayerBuildingEventHandler or org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler.jclinit; $jsf_LocalPlayerBuildingEventHandler__eventHandler }

    method initFields_LocalPlayerBuildingEventHandler() {
        self;
    }
    method jinit_LocalPlayerBuildingEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_LocalPlayerBuildingEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_LocalPlayerBuildingEventHandler or org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler.jclinit;
        return $jsf_LocalPlayerBuildingEventHandler__eventHandler;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $buildingEventListenerInterface = ($eventListenerInterface);
        $buildingEventListenerInterface.onBuildingEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler', org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler);


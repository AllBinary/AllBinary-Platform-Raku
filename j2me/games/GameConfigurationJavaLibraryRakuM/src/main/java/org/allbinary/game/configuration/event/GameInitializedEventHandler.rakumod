# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_GameInitializedEventHandler;
my $jsf_GameInitializedEventHandler__gameKeyEventHandler = Any;

class org::allbinary::game::configuration::event::GameInitializedEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_GameInitializedEventHandler or org::allbinary::game::configuration::event::GameInitializedEventHandler.jclinit; }

    method jclinit() {
        return if $jci_GameInitializedEventHandler;
        $jci_GameInitializedEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_GameInitializedEventHandler__gameKeyEventHandler = JR.c('org::allbinary::game::configuration::event::GameInitializedEventHandler').new.jinit_GameInitializedEventHandler_0();
    }
    method jsget_gameKeyEventHandler() is rw { $jci_GameInitializedEventHandler or org::allbinary::game::configuration::event::GameInitializedEventHandler.jclinit; $jsf_GameInitializedEventHandler__gameKeyEventHandler }

    method initFields_GameInitializedEventHandler() {
        self;
    }
    method jinit_GameInitializedEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_GameInitializedEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_GameInitializedEventHandler or org::allbinary::game::configuration::event::GameInitializedEventHandler.jclinit;
        return $jsf_GameInitializedEventHandler__gameKeyEventHandler;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $gameInitializedListenerInterface = ($eventListenerInterface);
        $gameInitializedListenerInterface.onGameInitialized_1($eventObject);
    }
}


JR.register('org::allbinary::game::configuration::event::GameInitializedEventHandler', org::allbinary::game::configuration::event::GameInitializedEventHandler);


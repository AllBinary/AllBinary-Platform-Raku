# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_GameFeatureEventHandler;
my $jsf_GameFeatureEventHandler__gameKeyEventHandler = Any;

class org::allbinary::game::configuration::event::GameFeatureEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_GameFeatureEventHandler or org::allbinary::game::configuration::event::GameFeatureEventHandler.jclinit; }

    method jclinit() {
        return if $jci_GameFeatureEventHandler;
        $jci_GameFeatureEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_GameFeatureEventHandler__gameKeyEventHandler = JR.c('org::allbinary::game::configuration::event::GameFeatureEventHandler').new.jinit_GameFeatureEventHandler_0();
    }
    method jsget_gameKeyEventHandler() is rw { $jci_GameFeatureEventHandler or org::allbinary::game::configuration::event::GameFeatureEventHandler.jclinit; $jsf_GameFeatureEventHandler__gameKeyEventHandler }

    method initFields_GameFeatureEventHandler() {
        self;
    }
    method jinit_GameFeatureEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_GameFeatureEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_GameFeatureEventHandler or org::allbinary::game::configuration::event::GameFeatureEventHandler.jclinit;
        return $jsf_GameFeatureEventHandler__gameKeyEventHandler;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $gameFeatureListenerInterface = ($eventListenerInterface);
        $gameFeatureListenerInterface.onGameFeatureChange_1($eventObject);
    }
}


JR.register('org::allbinary::game::configuration::event::GameFeatureEventHandler', org::allbinary::game::configuration::event::GameFeatureEventHandler);


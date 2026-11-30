# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_TechEventHandler;
my $jsf_TechEventHandler__eventHandler = Any;

class org::allbinary::game::rts::technology::event::TechEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_TechEventHandler or org::allbinary::game::rts::technology::event::TechEventHandler.jclinit; }

    method jclinit() {
        return if $jci_TechEventHandler;
        $jci_TechEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_TechEventHandler__eventHandler = JR.c('org::allbinary::game::rts::technology::event::TechEventHandler').new.jinit_TechEventHandler_0();
    }
    method jsget_eventHandler() is rw { $jci_TechEventHandler or org::allbinary::game::rts::technology::event::TechEventHandler.jclinit; $jsf_TechEventHandler__eventHandler }

    method initFields_TechEventHandler() {
        self;
    }
    method jinit_TechEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_TechEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_TechEventHandler or org::allbinary::game::rts::technology::event::TechEventHandler.jclinit;
        return $jsf_TechEventHandler__eventHandler;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $techEventListenerInterface = ($eventListenerInterface);
        $techEventListenerInterface.onTechEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::rts::technology::event::TechEventHandler', org::allbinary::game::rts::technology::event::TechEventHandler);


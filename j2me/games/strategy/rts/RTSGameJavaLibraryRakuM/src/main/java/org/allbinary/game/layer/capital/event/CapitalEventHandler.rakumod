# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_CapitalEventHandler;

class org::allbinary::game::layer::capital::event::CapitalEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_CapitalEventHandler or org::allbinary::game::layer::capital::event::CapitalEventHandler.jclinit; }

    method jclinit() {
        return if $jci_CapitalEventHandler;
        $jci_CapitalEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
    }

    method initFields_CapitalEventHandler() {
        self;
    }
    method jinit_CapitalEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_CapitalEventHandler();
        self;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $capitalEventListenerInterface = ($eventListenerInterface);
        $capitalEventListenerInterface.onCapitalChangeEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::layer::capital::event::CapitalEventHandler', org::allbinary::game::layer::capital::event::CapitalEventHandler);


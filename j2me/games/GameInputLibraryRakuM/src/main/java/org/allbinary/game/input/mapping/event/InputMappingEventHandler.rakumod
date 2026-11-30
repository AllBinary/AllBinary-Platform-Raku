# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_InputMappingEventHandler;
my $jsf_InputMappingEventHandler__gameKeyEventHandler = Any;

class org::allbinary::game::input::mapping::event::InputMappingEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_InputMappingEventHandler or org::allbinary::game::input::mapping::event::InputMappingEventHandler.jclinit; }

    method jclinit() {
        return if $jci_InputMappingEventHandler;
        $jci_InputMappingEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_InputMappingEventHandler__gameKeyEventHandler = JR.c('org::allbinary::game::input::mapping::event::InputMappingEventHandler').new.jinit_InputMappingEventHandler_0();
    }
    method jsget_gameKeyEventHandler() is rw { $jci_InputMappingEventHandler or org::allbinary::game::input::mapping::event::InputMappingEventHandler.jclinit; $jsf_InputMappingEventHandler__gameKeyEventHandler }

    method initFields_InputMappingEventHandler() {
        self;
    }
    method jinit_InputMappingEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_InputMappingEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_InputMappingEventHandler or org::allbinary::game::input::mapping::event::InputMappingEventHandler.jclinit;
        return $jsf_InputMappingEventHandler__gameKeyEventHandler;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $inputMappingEventListenerInterface = $eventListenerInterface;
        $inputMappingEventListenerInterface.onInputMappingEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::input::mapping::event::InputMappingEventHandler', org::allbinary::game::input::mapping::event::InputMappingEventHandler);


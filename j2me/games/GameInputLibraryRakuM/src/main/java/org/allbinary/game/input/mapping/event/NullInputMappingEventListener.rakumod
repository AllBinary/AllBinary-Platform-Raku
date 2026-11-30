# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface;
my $jci_NullInputMappingEventListener;
my $jsf_NullInputMappingEventListener__NULL_INPUT_MAPPING_EVENT_LISTENER = Any;

class org::allbinary::game::input::mapping::event::NullInputMappingEventListener is java::lang::Object does org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface {

    submethod TWEAK() { $jci_NullInputMappingEventListener or org::allbinary::game::input::mapping::event::NullInputMappingEventListener.jclinit; }

    method jclinit() {
        return if $jci_NullInputMappingEventListener;
        $jci_NullInputMappingEventListener = True;
        $jsf_NullInputMappingEventListener__NULL_INPUT_MAPPING_EVENT_LISTENER = JR.c('org::allbinary::game::input::mapping::event::NullInputMappingEventListener').new.jinit_NullInputMappingEventListener_0();
    }
    method jsget_NULL_INPUT_MAPPING_EVENT_LISTENER() is rw { $jci_NullInputMappingEventListener or org::allbinary::game::input::mapping::event::NullInputMappingEventListener.jclinit; $jsf_NullInputMappingEventListener__NULL_INPUT_MAPPING_EVENT_LISTENER }

    method initFields_NullInputMappingEventListener() {
        self;
    }

    method jinit_NullInputMappingEventListener_0() {
        self.jinit_Object_0();
        self.initFields_NullInputMappingEventListener();
        self;
    }
    method onInputMappingEvent_1($inputMappingEvent is copy) {
    }
    method onEvent_1($eventObject is copy) {
    }
}


JR.register('org::allbinary::game::input::mapping::event::NullInputMappingEventListener', org::allbinary::game::input::mapping::event::NullInputMappingEventListener);


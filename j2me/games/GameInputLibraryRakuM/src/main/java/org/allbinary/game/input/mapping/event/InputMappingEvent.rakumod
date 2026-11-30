# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_InputMappingEvent;

class org::allbinary::game::input::mapping::event::InputMappingEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_inputToGameKeyMapping is rw = Any;

    submethod TWEAK() { $jci_InputMappingEvent or org::allbinary::game::input::mapping::event::InputMappingEvent.jclinit; }

    method jclinit() {
        return if $jci_InputMappingEvent;
        $jci_InputMappingEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_InputMappingEvent() {
        $!jf_inputToGameKeyMapping = JR.c('org::allbinary::game::input::mapping::InputToGameKeyMapping').getNullInstance_0();
        self;
    }
    method jinit_InputMappingEvent_1($anyType is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_InputMappingEvent();
        self;
    }
    method setInputToGameKeyMapping_1($inputToGameKeyMapping is copy) {
        $!jf_inputToGameKeyMapping = $inputToGameKeyMapping;
    }
    method getInputToGameKeyMapping_0() {
        return $!jf_inputToGameKeyMapping;
    }
}


JR.register('org::allbinary::game::input::mapping::event::InputMappingEvent', org::allbinary::game::input::mapping::event::InputMappingEvent);


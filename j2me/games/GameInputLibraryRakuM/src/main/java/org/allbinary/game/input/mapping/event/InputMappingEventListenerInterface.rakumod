# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_InputMappingEventListenerInterface;

role org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InputMappingEventListenerInterface;
        $jci_InputMappingEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface', org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface);
JR.register('org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface_jstatics', org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface_jstatics);
#jdeclare: onInputMappingEvent_1


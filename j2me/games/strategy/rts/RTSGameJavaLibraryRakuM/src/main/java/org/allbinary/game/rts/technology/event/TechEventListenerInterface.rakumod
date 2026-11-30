# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_TechEventListenerInterface;

role org::allbinary::game::rts::technology::event::TechEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::rts::technology::event::TechEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TechEventListenerInterface;
        $jci_TechEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::rts::technology::event::TechEventListenerInterface', org::allbinary::game::rts::technology::event::TechEventListenerInterface);
JR.register('org::allbinary::game::rts::technology::event::TechEventListenerInterface_jstatics', org::allbinary::game::rts::technology::event::TechEventListenerInterface_jstatics);
#jdeclare: onTechEvent_1


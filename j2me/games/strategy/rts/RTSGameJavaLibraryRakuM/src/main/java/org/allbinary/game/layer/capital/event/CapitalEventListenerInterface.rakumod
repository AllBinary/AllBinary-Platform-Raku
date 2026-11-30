# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_CapitalEventListenerInterface;

role org::allbinary::game::layer::capital::event::CapitalEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::layer::capital::event::CapitalEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CapitalEventListenerInterface;
        $jci_CapitalEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::layer::capital::event::CapitalEventListenerInterface', org::allbinary::game::layer::capital::event::CapitalEventListenerInterface);
JR.register('org::allbinary::game::layer::capital::event::CapitalEventListenerInterface_jstatics', org::allbinary::game::layer::capital::event::CapitalEventListenerInterface_jstatics);
#jdeclare: onCapitalChangeEvent_1


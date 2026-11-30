# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_DestroyedEventListenerInterface;

role org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DestroyedEventListenerInterface;
        $jci_DestroyedEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface', org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface);
JR.register('org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface_jstatics', org::allbinary::game::combat::destroy::event::DestroyedEventListenerInterface_jstatics);
#jdeclare: onDestroyed_1


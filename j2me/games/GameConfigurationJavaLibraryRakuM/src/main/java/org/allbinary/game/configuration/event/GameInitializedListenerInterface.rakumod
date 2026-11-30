# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_GameInitializedListenerInterface;

role org::allbinary::game::configuration::event::GameInitializedListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::configuration::event::GameInitializedListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GameInitializedListenerInterface;
        $jci_GameInitializedListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::configuration::event::GameInitializedListenerInterface', org::allbinary::game::configuration::event::GameInitializedListenerInterface);
JR.register('org::allbinary::game::configuration::event::GameInitializedListenerInterface_jstatics', org::allbinary::game::configuration::event::GameInitializedListenerInterface_jstatics);
#jdeclare: onGameInitialized_1


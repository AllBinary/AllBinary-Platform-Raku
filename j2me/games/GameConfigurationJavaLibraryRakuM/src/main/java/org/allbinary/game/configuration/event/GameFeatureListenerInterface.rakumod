# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_GameFeatureListenerInterface;

role org::allbinary::game::configuration::event::GameFeatureListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::configuration::event::GameFeatureListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GameFeatureListenerInterface;
        $jci_GameFeatureListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::configuration::event::GameFeatureListenerInterface', org::allbinary::game::configuration::event::GameFeatureListenerInterface);
JR.register('org::allbinary::game::configuration::event::GameFeatureListenerInterface_jstatics', org::allbinary::game::configuration::event::GameFeatureListenerInterface_jstatics);
#jdeclare: onGameFeatureChange_1


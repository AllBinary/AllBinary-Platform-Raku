# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
my $jci_HealthListenerInterface;

role org::allbinary::game::health::HealthListenerInterface {
}

class org::allbinary::game::health::HealthListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HealthListenerInterface;
        $jci_HealthListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::health::HealthListenerInterface', org::allbinary::game::health::HealthListenerInterface);
JR.register('org::allbinary::game::health::HealthListenerInterface_jstatics', org::allbinary::game::health::HealthListenerInterface_jstatics);
#jdeclare: onHealthChange_0


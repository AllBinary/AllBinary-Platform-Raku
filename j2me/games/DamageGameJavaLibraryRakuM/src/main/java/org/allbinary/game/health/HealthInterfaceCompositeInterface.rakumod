# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
my $jci_HealthInterfaceCompositeInterface;

role org::allbinary::game::health::HealthInterfaceCompositeInterface {
}

class org::allbinary::game::health::HealthInterfaceCompositeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HealthInterfaceCompositeInterface;
        $jci_HealthInterfaceCompositeInterface = True;
    }
    
}


JR.register('org::allbinary::game::health::HealthInterfaceCompositeInterface', org::allbinary::game::health::HealthInterfaceCompositeInterface);
JR.register('org::allbinary::game::health::HealthInterfaceCompositeInterface_jstatics', org::allbinary::game::health::HealthInterfaceCompositeInterface_jstatics);
#jdeclare: getHealthInterface_0


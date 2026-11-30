# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
my $jci_HealthInterface;

role org::allbinary::game::health::HealthInterface {
}

class org::allbinary::game::health::HealthInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HealthInterface;
        $jci_HealthInterface = True;
    }
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::game::health::HealthInterface', org::allbinary::game::health::HealthInterface);
JR.register('org::allbinary::game::health::HealthInterface_jstatics', org::allbinary::game::health::HealthInterface_jstatics);
#jdeclare: isAlive_0 damage_1 heal_1 healMax_0 getMaxHealth_0 setMaxHealth_1 getHealth_0 addListener_1


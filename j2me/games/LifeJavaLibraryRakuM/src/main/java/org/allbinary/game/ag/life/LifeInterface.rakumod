# Generated Code Do Not Modify
# package org.allbinary.game.ag.life
use v6.d;
need JR;
need java::lang::Object;
my $jci_LifeInterface;

role org::allbinary::game::ag::life::LifeInterface {
}

class org::allbinary::game::ag::life::LifeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_LifeInterface;
        $jci_LifeInterface = True;
    }
    
    
    
    
    
    
    
}


JR.register('org::allbinary::game::ag::life::LifeInterface', org::allbinary::game::ag::life::LifeInterface);
JR.register('org::allbinary::game::ag::life::LifeInterface_jstatics', org::allbinary::game::ag::life::LifeInterface_jstatics);
#jdeclare: get_0 set_1 reset_0 add_1 deaths_1 getMaxlives_0 isAlive_0


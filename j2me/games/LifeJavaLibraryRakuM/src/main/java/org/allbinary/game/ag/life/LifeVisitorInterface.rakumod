# Generated Code Do Not Modify
# package org.allbinary.game.ag.life
use v6.d;
need JR;
need java::lang::Object;
my $jci_LifeVisitorInterface;

role org::allbinary::game::ag::life::LifeVisitorInterface {
}

class org::allbinary::game::ag::life::LifeVisitorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_LifeVisitorInterface;
        $jci_LifeVisitorInterface = True;
    }
    
}


JR.register('org::allbinary::game::ag::life::LifeVisitorInterface', org::allbinary::game::ag::life::LifeVisitorInterface);
JR.register('org::allbinary::game::ag::life::LifeVisitorInterface_jstatics', org::allbinary::game::ag::life::LifeVisitorInterface_jstatics);
#jdeclare: visit_1


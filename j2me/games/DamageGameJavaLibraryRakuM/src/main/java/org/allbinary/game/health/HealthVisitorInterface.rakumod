# Generated Code Do Not Modify
# package org.allbinary.game.health
use v6.d;
need JR;
need java::lang::Object;
my $jci_HealthVisitorInterface;

role org::allbinary::game::health::HealthVisitorInterface {
}

class org::allbinary::game::health::HealthVisitorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HealthVisitorInterface;
        $jci_HealthVisitorInterface = True;
    }
    
}


JR.register('org::allbinary::game::health::HealthVisitorInterface', org::allbinary::game::health::HealthVisitorInterface);
JR.register('org::allbinary::game::health::HealthVisitorInterface_jstatics', org::allbinary::game::health::HealthVisitorInterface_jstatics);
#jdeclare: visit_1


# Generated Code Do Not Modify
# package org.allbinary.game.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInitializationInterface;

role org::allbinary::game::init::GameInitializationInterface {
}

class org::allbinary::game::init::GameInitializationInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GameInitializationInterface;
        $jci_GameInitializationInterface = True;
    }
    
}


JR.register('org::allbinary::game::init::GameInitializationInterface', org::allbinary::game::init::GameInitializationInterface);
JR.register('org::allbinary::game::init::GameInitializationInterface_jstatics', org::allbinary::game::init::GameInitializationInterface_jstatics);
#jdeclare: init_3


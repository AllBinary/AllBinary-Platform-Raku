# Generated Code Do Not Modify
# package org.allbinary.game.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInitializationInterfaceFactoryInterface;

role org::allbinary::game::init::GameInitializationInterfaceFactoryInterface {
}

class org::allbinary::game::init::GameInitializationInterfaceFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GameInitializationInterfaceFactoryInterface;
        $jci_GameInitializationInterfaceFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::game::init::GameInitializationInterfaceFactoryInterface', org::allbinary::game::init::GameInitializationInterfaceFactoryInterface);
JR.register('org::allbinary::game::init::GameInitializationInterfaceFactoryInterface_jstatics', org::allbinary::game::init::GameInitializationInterfaceFactoryInterface_jstatics);
#jdeclare: getInstance_0


# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_IntermissionEnableListenerInterface;

role org::allbinary::game::IntermissionEnableListenerInterface {
}

class org::allbinary::game::IntermissionEnableListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_IntermissionEnableListenerInterface;
        $jci_IntermissionEnableListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::IntermissionEnableListenerInterface', org::allbinary::game::IntermissionEnableListenerInterface);
JR.register('org::allbinary::game::IntermissionEnableListenerInterface_jstatics', org::allbinary::game::IntermissionEnableListenerInterface_jstatics);
#jdeclare: notifyIntermission_1


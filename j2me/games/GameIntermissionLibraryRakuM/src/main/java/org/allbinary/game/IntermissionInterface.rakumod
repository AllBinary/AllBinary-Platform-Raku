# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_IntermissionInterface;

role org::allbinary::game::IntermissionInterface {
}

class org::allbinary::game::IntermissionInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_IntermissionInterface;
        $jci_IntermissionInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::game::IntermissionInterface', org::allbinary::game::IntermissionInterface);
JR.register('org::allbinary::game::IntermissionInterface_jstatics', org::allbinary::game::IntermissionInterface_jstatics);
#jdeclare: getTimeDelayHelper_0 isEnabled_0 setEnabled_1 setListener_1


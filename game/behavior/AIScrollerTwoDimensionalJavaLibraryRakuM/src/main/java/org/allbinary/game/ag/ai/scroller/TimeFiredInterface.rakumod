# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
my $jci_TimeFiredInterface;

role org::allbinary::game::ag::ai::scroller::TimeFiredInterface {
}

class org::allbinary::game::ag::ai::scroller::TimeFiredInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TimeFiredInterface;
        $jci_TimeFiredInterface = True;
    }
    
}


JR.register('org::allbinary::game::ag::ai::scroller::TimeFiredInterface', org::allbinary::game::ag::ai::scroller::TimeFiredInterface);
JR.register('org::allbinary::game::ag::ai::scroller::TimeFiredInterface_jstatics', org::allbinary::game::ag::ai::scroller::TimeFiredInterface_jstatics);
#jdeclare: getLastFireTime_0


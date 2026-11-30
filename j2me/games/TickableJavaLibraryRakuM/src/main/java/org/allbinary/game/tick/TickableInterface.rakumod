# Generated Code Do Not Modify
# package org.allbinary.game.tick
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::NamedInterface;
my $jci_TickableInterface;

role org::allbinary::game::tick::TickableInterface does org::allbinary::layer::NamedInterface {
}

class org::allbinary::game::tick::TickableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TickableInterface;
        $jci_TickableInterface = True;
    }
    
}


JR.register('org::allbinary::game::tick::TickableInterface', org::allbinary::game::tick::TickableInterface);
JR.register('org::allbinary::game::tick::TickableInterface_jstatics', org::allbinary::game::tick::TickableInterface_jstatics);
#jdeclare: processTick_1


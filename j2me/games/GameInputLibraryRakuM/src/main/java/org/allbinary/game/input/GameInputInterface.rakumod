# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::NamedInterface;
my $jci_GameInputInterface;

role org::allbinary::game::input::GameInputInterface does org::allbinary::layer::NamedInterface {
}

class org::allbinary::game::input::GameInputInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GameInputInterface;
        $jci_GameInputInterface = True;
    }
    
    
}


JR.register('org::allbinary::game::input::GameInputInterface', org::allbinary::game::input::GameInputInterface);
JR.register('org::allbinary::game::input::GameInputInterface_jstatics', org::allbinary::game::input::GameInputInterface_jstatics);
#jdeclare: processInput_1 initInputProcessors_0


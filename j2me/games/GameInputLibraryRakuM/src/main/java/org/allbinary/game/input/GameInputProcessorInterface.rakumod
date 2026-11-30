# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInputProcessorInterface;

role org::allbinary::game::input::GameInputProcessorInterface {
}

class org::allbinary::game::input::GameInputProcessorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GameInputProcessorInterface;
        $jci_GameInputProcessorInterface = True;
    }
    
}


JR.register('org::allbinary::game::input::GameInputProcessorInterface', org::allbinary::game::input::GameInputProcessorInterface);
JR.register('org::allbinary::game::input::GameInputProcessorInterface_jstatics', org::allbinary::game::input::GameInputProcessorInterface_jstatics);
#jdeclare: onInput_1


# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::GameInputInterface;
my $jci_PlayerGameInputCompositeInterface;

role org::allbinary::game::input::PlayerGameInputCompositeInterface does org::allbinary::game::input::GameInputInterface {
}

class org::allbinary::game::input::PlayerGameInputCompositeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PlayerGameInputCompositeInterface;
        $jci_PlayerGameInputCompositeInterface = True;
    }
    
}


JR.register('org::allbinary::game::input::PlayerGameInputCompositeInterface', org::allbinary::game::input::PlayerGameInputCompositeInterface);
JR.register('org::allbinary::game::input::PlayerGameInputCompositeInterface_jstatics', org::allbinary::game::input::PlayerGameInputCompositeInterface_jstatics);
#jdeclare: getPlayerGameInput_0


# Generated Code Do Not Modify
# package org.allbinary.game.state
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameStateCompositeInterface;

role org::allbinary::game::state::GameStateCompositeInterface {
}

class org::allbinary::game::state::GameStateCompositeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GameStateCompositeInterface;
        $jci_GameStateCompositeInterface = True;
    }
    
    
}


JR.register('org::allbinary::game::state::GameStateCompositeInterface', org::allbinary::game::state::GameStateCompositeInterface);
JR.register('org::allbinary::game::state::GameStateCompositeInterface_jstatics', org::allbinary::game::state::GameStateCompositeInterface_jstatics);
#jdeclare: setGameState_1 getGameState_0


# Generated Code Do Not Modify
# package org.allbinary.game.state
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameState;

class org::allbinary::game::state::GameState is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_GameState or org::allbinary::game::state::GameState.jclinit; }

    method jclinit() {
        return if $jci_GameState;
        $jci_GameState = True;
    }

    method initFields_GameState() {
        self;
    }
    method jinit_GameState_2($name is copy, $state is copy) {
        self.jinit_Object_0();
        self.initFields_GameState();
        $!jf_name = $name;
        self;
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::game::state::GameState', org::allbinary::game::state::GameState);


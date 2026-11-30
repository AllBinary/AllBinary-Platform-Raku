# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_DemoGameMidletState;

class org::allbinary::game::midlet::DemoGameMidletState is java::lang::Object {

    submethod TWEAK() { $jci_DemoGameMidletState or org::allbinary::game::midlet::DemoGameMidletState.jclinit; }

    method jclinit() {
        return if $jci_DemoGameMidletState;
        $jci_DemoGameMidletState = True;
    }

    method initFields_DemoGameMidletState() {
        self;
    }
    method jinit_DemoGameMidletState_0() {
        self.jinit_Object_0();
        self.initFields_DemoGameMidletState();
        self;
    }
}


JR.register('org::allbinary::game::midlet::DemoGameMidletState', org::allbinary::game::midlet::DemoGameMidletState);


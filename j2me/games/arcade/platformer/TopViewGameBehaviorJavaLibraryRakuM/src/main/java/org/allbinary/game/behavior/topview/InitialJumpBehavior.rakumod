# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitialJumpBehavior;

class org::allbinary::game::behavior::topview::InitialJumpBehavior is java::lang::Object {

    submethod TWEAK() { $jci_InitialJumpBehavior or org::allbinary::game::behavior::topview::InitialJumpBehavior.jclinit; }

    method jclinit() {
        return if $jci_InitialJumpBehavior;
        $jci_InitialJumpBehavior = True;
    }

    method initFields_InitialJumpBehavior() {
        self;
    }

    method jinit_InitialJumpBehavior_0() {
        self.jinit_Object_0();
        self.initFields_InitialJumpBehavior();
        self;
    }
    method process_0() {
    }
}


JR.register('org::allbinary::game::behavior::topview::InitialJumpBehavior', org::allbinary::game::behavior::topview::InitialJumpBehavior);


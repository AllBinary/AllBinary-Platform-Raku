# Generated Code Do Not Modify
# package org.allbinary.game.layer.behavior
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameLayerBehavior;

class org::allbinary::game::layer::behavior::GameLayerBehavior is java::lang::Object {

    submethod TWEAK() { $jci_GameLayerBehavior or org::allbinary::game::layer::behavior::GameLayerBehavior.jclinit; }

    method jclinit() {
        return if $jci_GameLayerBehavior;
        $jci_GameLayerBehavior = True;
    }

    method initFields_GameLayerBehavior() {
        self;
    }

    method jinit_GameLayerBehavior_0() {
        self.jinit_Object_0();
        self.initFields_GameLayerBehavior();
        self;
    }
}


JR.register('org::allbinary::game::layer::behavior::GameLayerBehavior', org::allbinary::game::layer::behavior::GameLayerBehavior);


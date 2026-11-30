# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::combat::destroy::DestroyableBaseBehavior;
my $jci_DestroyableSimpleBehavior;

class org::allbinary::game::combat::destroy::DestroyableSimpleBehavior is org::allbinary::game::combat::destroy::DestroyableBaseBehavior {
    has $.jf_ownerLayer is rw = Any;
    has $.jf_destroyed is rw = False;

    submethod TWEAK() { $jci_DestroyableSimpleBehavior or org::allbinary::game::combat::destroy::DestroyableSimpleBehavior.jclinit; }

    method jclinit() {
        return if $jci_DestroyableSimpleBehavior;
        $jci_DestroyableSimpleBehavior = True;
        org::allbinary::game::combat::destroy::DestroyableBaseBehavior.jclinit;
    }

    method initFields_DestroyableSimpleBehavior() {
        $!jf_destroyed = False;
        self;
    }
    method jinit_DestroyableSimpleBehavior_1($ownerLayer is copy) {
        self.jinit_DestroyableBaseBehavior_0();
        self.initFields_DestroyableSimpleBehavior();
        $!jf_ownerLayer = $ownerLayer;
        self;
    }
    method isDestroyed_0() {
        return $!jf_destroyed;
    }
    method setDestroyed_1($destroyed is copy) {
        $!jf_destroyed = $destroyed;
        if (self.isDestroyed_0()) {
            JR.c('org::allbinary::game::combat::destroy::DestroyedLayerProcessor').getInstance_0().add_1($!jf_ownerLayer);
        }
    }
}


JR.register('org::allbinary::game::combat::destroy::DestroyableSimpleBehavior', org::allbinary::game::combat::destroy::DestroyableSimpleBehavior);


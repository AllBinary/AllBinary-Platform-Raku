# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialRightGameInputProcessor;

class org::allbinary::game::layer::special::SpecialRightGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialRightGameInputProcessor or org::allbinary::game::layer::special::SpecialRightGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialRightGameInputProcessor;
        $jci_SpecialRightGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialRightGameInputProcessor() {
        self;
    }
    method jinit_SpecialRightGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialRightGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_collidableDestroyableDamageableLayer.right_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialRightGameInputProcessor', org::allbinary::game::layer::special::SpecialRightGameInputProcessor);


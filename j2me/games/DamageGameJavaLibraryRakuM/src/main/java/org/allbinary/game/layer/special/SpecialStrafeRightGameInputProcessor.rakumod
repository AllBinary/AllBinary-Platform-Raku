# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialStrafeRightGameInputProcessor;

class org::allbinary::game::layer::special::SpecialStrafeRightGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialStrafeRightGameInputProcessor or org::allbinary::game::layer::special::SpecialStrafeRightGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialStrafeRightGameInputProcessor;
        $jci_SpecialStrafeRightGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialStrafeRightGameInputProcessor() {
        self;
    }
    method jinit_SpecialStrafeRightGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialStrafeRightGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_collidableDestroyableDamageableLayer.strafeRight_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialStrafeRightGameInputProcessor', org::allbinary::game::layer::special::SpecialStrafeRightGameInputProcessor);


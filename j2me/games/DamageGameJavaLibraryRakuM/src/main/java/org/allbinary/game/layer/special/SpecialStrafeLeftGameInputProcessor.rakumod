# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialStrafeLeftGameInputProcessor;

class org::allbinary::game::layer::special::SpecialStrafeLeftGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialStrafeLeftGameInputProcessor or org::allbinary::game::layer::special::SpecialStrafeLeftGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialStrafeLeftGameInputProcessor;
        $jci_SpecialStrafeLeftGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialStrafeLeftGameInputProcessor() {
        self;
    }
    method jinit_SpecialStrafeLeftGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialStrafeLeftGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_collidableDestroyableDamageableLayer.strafeLeft_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialStrafeLeftGameInputProcessor', org::allbinary::game::layer::special::SpecialStrafeLeftGameInputProcessor);


# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialDownGameInputProcessor;

class org::allbinary::game::layer::special::SpecialDownGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialDownGameInputProcessor or org::allbinary::game::layer::special::SpecialDownGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialDownGameInputProcessor;
        $jci_SpecialDownGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialDownGameInputProcessor() {
        self;
    }
    method jinit_SpecialDownGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialDownGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_collidableDestroyableDamageableLayer.down_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialDownGameInputProcessor', org::allbinary::game::layer::special::SpecialDownGameInputProcessor);


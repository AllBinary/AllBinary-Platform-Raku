# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialLeftGameInputProcessor;

class org::allbinary::game::layer::special::SpecialLeftGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialLeftGameInputProcessor or org::allbinary::game::layer::special::SpecialLeftGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialLeftGameInputProcessor;
        $jci_SpecialLeftGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialLeftGameInputProcessor() {
        self;
    }
    method jinit_SpecialLeftGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialLeftGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_collidableDestroyableDamageableLayer.left_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialLeftGameInputProcessor', org::allbinary::game::layer::special::SpecialLeftGameInputProcessor);


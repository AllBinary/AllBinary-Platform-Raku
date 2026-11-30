# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialUpGameInputProcessor;

class org::allbinary::game::layer::special::SpecialUpGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialUpGameInputProcessor or org::allbinary::game::layer::special::SpecialUpGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialUpGameInputProcessor;
        $jci_SpecialUpGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialUpGameInputProcessor() {
        self;
    }
    method jinit_SpecialUpGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialUpGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_collidableDestroyableDamageableLayer.up_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialUpGameInputProcessor', org::allbinary::game::layer::special::SpecialUpGameInputProcessor);


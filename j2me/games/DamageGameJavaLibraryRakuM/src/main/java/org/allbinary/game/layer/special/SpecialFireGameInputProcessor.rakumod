# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialFireGameInputProcessor;

class org::allbinary::game::layer::special::SpecialFireGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialFireGameInputProcessor or org::allbinary::game::layer::special::SpecialFireGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialFireGameInputProcessor;
        $jci_SpecialFireGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialFireGameInputProcessor() {
        self;
    }
    method jinit_SpecialFireGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialFireGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_collidableDestroyableDamageableLayer.fire_2($allbinaryLayerManager, $gameKeyEvent);
    }
}


JR.register('org::allbinary::game::layer::special::SpecialFireGameInputProcessor', org::allbinary::game::layer::special::SpecialFireGameInputProcessor);


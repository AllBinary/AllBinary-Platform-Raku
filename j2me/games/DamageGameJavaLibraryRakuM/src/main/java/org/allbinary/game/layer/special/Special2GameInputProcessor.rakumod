# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_Special2GameInputProcessor;

class org::allbinary::game::layer::special::Special2GameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_Special2GameInputProcessor or org::allbinary::game::layer::special::Special2GameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_Special2GameInputProcessor;
        $jci_Special2GameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_Special2GameInputProcessor() {
        self;
    }
    method jinit_Special2GameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_Special2GameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_collidableDestroyableDamageableLayer.special2_2($allbinaryLayerManager, $gameKeyEvent);
    }
}


JR.register('org::allbinary::game::layer::special::Special2GameInputProcessor', org::allbinary::game::layer::special::Special2GameInputProcessor);


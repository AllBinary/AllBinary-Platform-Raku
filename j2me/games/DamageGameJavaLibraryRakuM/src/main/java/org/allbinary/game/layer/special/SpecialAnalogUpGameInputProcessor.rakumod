# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialAnalogUpGameInputProcessor;

class org::allbinary::game::layer::special::SpecialAnalogUpGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialAnalogUpGameInputProcessor or org::allbinary::game::layer::special::SpecialAnalogUpGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialAnalogUpGameInputProcessor;
        $jci_SpecialAnalogUpGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialAnalogUpGameInputProcessor() {
        self;
    }
    method jinit_SpecialAnalogUpGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialAnalogUpGameInputProcessor();
        self;
    }
    method processAnalog_3($allbinaryLayerManager is copy, $gameKeyEvent is copy, $yAnalogValue is copy) {
        self.jf_collidableDestroyableDamageableLayer.upAnalog_1($yAnalogValue);
    }
}


JR.register('org::allbinary::game::layer::special::SpecialAnalogUpGameInputProcessor', org::allbinary::game::layer::special::SpecialAnalogUpGameInputProcessor);


# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialAnalogDownGameInputProcessor;

class org::allbinary::game::layer::special::SpecialAnalogDownGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialAnalogDownGameInputProcessor or org::allbinary::game::layer::special::SpecialAnalogDownGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialAnalogDownGameInputProcessor;
        $jci_SpecialAnalogDownGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialAnalogDownGameInputProcessor() {
        self;
    }
    method jinit_SpecialAnalogDownGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialAnalogDownGameInputProcessor();
        self;
    }
    method processAnalog_3($allbinaryLayerManager is copy, $gameKeyEvent is copy, $yAnalogValue is copy) {
        self.jf_collidableDestroyableDamageableLayer.downAnalog_1($yAnalogValue);
    }
}


JR.register('org::allbinary::game::layer::special::SpecialAnalogDownGameInputProcessor', org::allbinary::game::layer::special::SpecialAnalogDownGameInputProcessor);


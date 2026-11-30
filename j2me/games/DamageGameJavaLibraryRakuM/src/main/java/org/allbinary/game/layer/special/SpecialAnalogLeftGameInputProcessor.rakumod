# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialAnalogLeftGameInputProcessor;

class org::allbinary::game::layer::special::SpecialAnalogLeftGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialAnalogLeftGameInputProcessor or org::allbinary::game::layer::special::SpecialAnalogLeftGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialAnalogLeftGameInputProcessor;
        $jci_SpecialAnalogLeftGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialAnalogLeftGameInputProcessor() {
        self;
    }
    method jinit_SpecialAnalogLeftGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialAnalogLeftGameInputProcessor();
        self;
    }
    method processAnalog_3($allbinaryLayerManager is copy, $gameKeyEvent is copy, $xAnalogValue is copy) {
        self.jf_collidableDestroyableDamageableLayer.leftAnalog_1($xAnalogValue);
    }
}


JR.register('org::allbinary::game::layer::special::SpecialAnalogLeftGameInputProcessor', org::allbinary::game::layer::special::SpecialAnalogLeftGameInputProcessor);


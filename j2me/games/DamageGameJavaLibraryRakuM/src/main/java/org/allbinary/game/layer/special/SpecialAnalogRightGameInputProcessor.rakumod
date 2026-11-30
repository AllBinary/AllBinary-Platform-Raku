# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialAnalogRightGameInputProcessor;

class org::allbinary::game::layer::special::SpecialAnalogRightGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialAnalogRightGameInputProcessor or org::allbinary::game::layer::special::SpecialAnalogRightGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialAnalogRightGameInputProcessor;
        $jci_SpecialAnalogRightGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialAnalogRightGameInputProcessor() {
        self;
    }
    method jinit_SpecialAnalogRightGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialAnalogRightGameInputProcessor();
        self;
    }
    method processAnalog_3($allbinaryLayerManager is copy, $gameKeyEvent is copy, $xAnalogValue is copy) {
        self.jf_collidableDestroyableDamageableLayer.rightAnalog_1($xAnalogValue);
    }
}


JR.register('org::allbinary::game::layer::special::SpecialAnalogRightGameInputProcessor', org::allbinary::game::layer::special::SpecialAnalogRightGameInputProcessor);


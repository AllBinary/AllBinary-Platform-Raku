# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialAnalogLeftTriggerGameInputProcessor;

class org::allbinary::game::layer::special::SpecialAnalogLeftTriggerGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialAnalogLeftTriggerGameInputProcessor or org::allbinary::game::layer::special::SpecialAnalogLeftTriggerGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialAnalogLeftTriggerGameInputProcessor;
        $jci_SpecialAnalogLeftTriggerGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialAnalogLeftTriggerGameInputProcessor() {
        self;
    }
    method jinit_SpecialAnalogLeftTriggerGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialAnalogLeftTriggerGameInputProcessor();
        self;
    }
    method processAnalog_3($allbinaryLayerManager is copy, $gameKeyEvent is copy, $yAnalogValue is copy) {
        self.jf_collidableDestroyableDamageableLayer.leftTrigger_3($allbinaryLayerManager, $gameKeyEvent, $yAnalogValue);
    }
}


JR.register('org::allbinary::game::layer::special::SpecialAnalogLeftTriggerGameInputProcessor', org::allbinary::game::layer::special::SpecialAnalogLeftTriggerGameInputProcessor);


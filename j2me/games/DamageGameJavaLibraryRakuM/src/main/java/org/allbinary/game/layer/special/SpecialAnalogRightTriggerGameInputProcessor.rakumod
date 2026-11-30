# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputProcessor;
my $jci_SpecialAnalogRightTriggerGameInputProcessor;

class org::allbinary::game::layer::special::SpecialAnalogRightTriggerGameInputProcessor is org::allbinary::game::layer::special::SpecialGameInputProcessor {

    submethod TWEAK() { $jci_SpecialAnalogRightTriggerGameInputProcessor or org::allbinary::game::layer::special::SpecialAnalogRightTriggerGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialAnalogRightTriggerGameInputProcessor;
        $jci_SpecialAnalogRightTriggerGameInputProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputProcessor.jclinit;
    }

    method initFields_SpecialAnalogRightTriggerGameInputProcessor() {
        self;
    }
    method jinit_SpecialAnalogRightTriggerGameInputProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialAnalogRightTriggerGameInputProcessor();
        self;
    }
    method processAnalog_3($allbinaryLayerManager is copy, $gameKeyEvent is copy, $yAnalogValue is copy) {
        self.jf_collidableDestroyableDamageableLayer.rightTrigger_3($allbinaryLayerManager, $gameKeyEvent, $yAnalogValue);
    }
}


JR.register('org::allbinary::game::layer::special::SpecialAnalogRightTriggerGameInputProcessor', org::allbinary::game::layer::special::SpecialAnalogRightTriggerGameInputProcessor);


# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor;
my $jci_Special5GameInputInterfaceProcessor;

class org::allbinary::game::layer::special::Special5GameInputInterfaceProcessor is org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor {

    submethod TWEAK() { $jci_Special5GameInputInterfaceProcessor or org::allbinary::game::layer::special::Special5GameInputInterfaceProcessor.jclinit; }

    method jclinit() {
        return if $jci_Special5GameInputInterfaceProcessor;
        $jci_Special5GameInputInterfaceProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor.jclinit;
    }

    method initFields_Special5GameInputInterfaceProcessor() {
        self;
    }
    method jinit_Special5GameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_Special5GameInputInterfaceProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_specialGameInputInterface.special5_2($allbinaryLayerManager, $gameKeyEvent);
    }
}


JR.register('org::allbinary::game::layer::special::Special5GameInputInterfaceProcessor', org::allbinary::game::layer::special::Special5GameInputInterfaceProcessor);


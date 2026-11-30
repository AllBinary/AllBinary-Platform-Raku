# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor;
my $jci_SpecialDownGameInputInterfaceProcessor;

class org::allbinary::game::layer::special::SpecialDownGameInputInterfaceProcessor is org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor {

    submethod TWEAK() { $jci_SpecialDownGameInputInterfaceProcessor or org::allbinary::game::layer::special::SpecialDownGameInputInterfaceProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialDownGameInputInterfaceProcessor;
        $jci_SpecialDownGameInputInterfaceProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor.jclinit;
    }

    method initFields_SpecialDownGameInputInterfaceProcessor() {
        self;
    }
    method jinit_SpecialDownGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialDownGameInputInterfaceProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_specialGameInputInterface.down_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialDownGameInputInterfaceProcessor', org::allbinary::game::layer::special::SpecialDownGameInputInterfaceProcessor);


# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor;
my $jci_SpecialUpGameInputInterfaceProcessor;

class org::allbinary::game::layer::special::SpecialUpGameInputInterfaceProcessor is org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor {

    submethod TWEAK() { $jci_SpecialUpGameInputInterfaceProcessor or org::allbinary::game::layer::special::SpecialUpGameInputInterfaceProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialUpGameInputInterfaceProcessor;
        $jci_SpecialUpGameInputInterfaceProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor.jclinit;
    }

    method initFields_SpecialUpGameInputInterfaceProcessor() {
        self;
    }
    method jinit_SpecialUpGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialUpGameInputInterfaceProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_specialGameInputInterface.up_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialUpGameInputInterfaceProcessor', org::allbinary::game::layer::special::SpecialUpGameInputInterfaceProcessor);


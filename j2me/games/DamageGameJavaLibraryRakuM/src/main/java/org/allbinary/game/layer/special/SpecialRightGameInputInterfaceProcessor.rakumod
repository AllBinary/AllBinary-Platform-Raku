# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor;
my $jci_SpecialRightGameInputInterfaceProcessor;

class org::allbinary::game::layer::special::SpecialRightGameInputInterfaceProcessor is org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor {

    submethod TWEAK() { $jci_SpecialRightGameInputInterfaceProcessor or org::allbinary::game::layer::special::SpecialRightGameInputInterfaceProcessor.jclinit; }

    method jclinit() {
        return if $jci_SpecialRightGameInputInterfaceProcessor;
        $jci_SpecialRightGameInputInterfaceProcessor = True;
        org::allbinary::game::layer::special::SpecialGameInputInterfaceProcessor.jclinit;
    }

    method initFields_SpecialRightGameInputInterfaceProcessor() {
        self;
    }
    method jinit_SpecialRightGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer is copy) {
        self.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        self.initFields_SpecialRightGameInputInterfaceProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_specialGameInputInterface.right_0();
    }
}


JR.register('org::allbinary::game::layer::special::SpecialRightGameInputInterfaceProcessor', org::allbinary::game::layer::special::SpecialRightGameInputInterfaceProcessor);


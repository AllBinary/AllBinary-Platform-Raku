# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_ArrayAI;

class org::allbinary::game::ag::ai::ArrayAI is org::allbinary::game::ai::BasicAI {
    has $.jf_artificialIntelligenceInterfaceArray is rw = Any;

    submethod TWEAK() { $jci_ArrayAI or org::allbinary::game::ag::ai::ArrayAI.jclinit; }

    method jclinit() {
        return if $jci_ArrayAI;
        $jci_ArrayAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_ArrayAI() {
        self;
    }
    method jinit_ArrayAI_3($artificialIntelligenceInterface is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_ArrayAI();
        $!jf_artificialIntelligenceInterfaceArray = $artificialIntelligenceInterface;
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        my $size = $!jf_artificialIntelligenceInterfaceArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_artificialIntelligenceInterfaceArray[$index].processAI_1($allBinaryLayerManager);
        }
        }
    }
    method getArtificialIntelligenceInterface_0() {
        return $!jf_artificialIntelligenceInterfaceArray;
    }
}


JR.register('org::allbinary::game::ag::ai::ArrayAI', org::allbinary::game::ag::ai::ArrayAI);


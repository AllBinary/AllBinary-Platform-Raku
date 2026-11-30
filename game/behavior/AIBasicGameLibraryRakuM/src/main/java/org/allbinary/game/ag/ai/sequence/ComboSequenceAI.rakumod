# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.sequence
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::ai::sequence::SequenceAI;
my $jci_ComboSequenceAI;

class org::allbinary::game::ag::ai::sequence::ComboSequenceAI is org::allbinary::game::ag::ai::sequence::SequenceAI {

    submethod TWEAK() { $jci_ComboSequenceAI or org::allbinary::game::ag::ai::sequence::ComboSequenceAI.jclinit; }

    method jclinit() {
        return if $jci_ComboSequenceAI;
        $jci_ComboSequenceAI = True;
        org::allbinary::game::ag::ai::sequence::SequenceAI.jclinit;
    }

    method initFields_ComboSequenceAI() {
        self;
    }
    method jinit_ComboSequenceAI_3($artificialIntelligenceInterface is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_SequenceAI_3($artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
        self.initFields_ComboSequenceAI();
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        my $artificialIntelligenceInterfaceArray = self.getArtificialIntelligenceInterface_0();
        my $size = $artificialIntelligenceInterfaceArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            self.setIndex_1($index);
            self.org::allbinary::game::ag::ai::sequence::SequenceAI::processAI_1($allBinaryLayerManager);
        }
        }
    }
}


JR.register('org::allbinary::game::ag::ai::sequence::ComboSequenceAI', org::allbinary::game::ag::ai::sequence::ComboSequenceAI);


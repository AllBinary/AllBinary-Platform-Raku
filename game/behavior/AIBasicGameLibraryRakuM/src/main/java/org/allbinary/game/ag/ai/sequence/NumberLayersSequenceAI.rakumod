# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.sequence
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::ai::sequence::SequenceAI;
my $jci_NumberLayersSequenceAI;

class org::allbinary::game::ag::ai::sequence::NumberLayersSequenceAI is org::allbinary::game::ag::ai::sequence::SequenceAI {
    has $.jf_numberOfLayersLeft is rw = 0;

    submethod TWEAK() { $jci_NumberLayersSequenceAI or org::allbinary::game::ag::ai::sequence::NumberLayersSequenceAI.jclinit; }

    method jclinit() {
        return if $jci_NumberLayersSequenceAI;
        $jci_NumberLayersSequenceAI = True;
        org::allbinary::game::ag::ai::sequence::SequenceAI.jclinit;
    }

    method initFields_NumberLayersSequenceAI() {
        self;
    }
    method jinit_NumberLayersSequenceAI_4($numberOfEnemiesLeft is copy, $artificialIntelligenceInterface is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_SequenceAI_3($artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
        self.initFields_NumberLayersSequenceAI();
        $!jf_numberOfLayersLeft = $numberOfEnemiesLeft;
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        if ((self.getIndex_0() == 0)) {
            if (($allBinaryLayerManager.getSize_0() < $!jf_numberOfLayersLeft)) {
                self.setIndex_1(1);
            }
        }
        self.org::allbinary::game::ag::ai::sequence::SequenceAI::processAI_1($allBinaryLayerManager);
    }
}


JR.register('org::allbinary::game::ag::ai::sequence::NumberLayersSequenceAI', org::allbinary::game::ag::ai::sequence::NumberLayersSequenceAI);


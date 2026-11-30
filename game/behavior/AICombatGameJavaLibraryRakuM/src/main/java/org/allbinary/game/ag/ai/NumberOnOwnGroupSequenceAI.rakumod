# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::ai::sequence::SequenceAI;
my $jci_NumberOnOwnGroupSequenceAI;

class org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAI is org::allbinary::game::ag::ai::sequence::SequenceAI {
    has $.jf_numberOnSameTeam is rw = Any;

    submethod TWEAK() { $jci_NumberOnOwnGroupSequenceAI or org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAI.jclinit; }

    method jclinit() {
        return if $jci_NumberOnOwnGroupSequenceAI;
        $jci_NumberOnOwnGroupSequenceAI = True;
        org::allbinary::game::ag::ai::sequence::SequenceAI.jclinit;
    }

    method initFields_NumberOnOwnGroupSequenceAI() {
        self;
    }
    method jinit_NumberOnOwnGroupSequenceAI_4($numberOnSameTeam is copy, $artificialIntelligenceInterface is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_SequenceAI_3($artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
        self.initFields_NumberOnOwnGroupSequenceAI();
        $!jf_numberOnSameTeam = $numberOnSameTeam;
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        my $layerInterface = self.getOwnerLayerInterface_0();
        my $index = self.getIndex_0();
        if (($!jf_numberOnSameTeam.elems > $index)) {
            my $size = JR.c('org::allbinary::game::layer::identification::GroupLayerManagerListener').getInstance_0().getGroupSizeFromInterface_1($layerInterface);
            if (($!jf_numberOnSameTeam[$index].intValue_0() > $size)) {
                self.next_0();
            }
        }
        self.org::allbinary::game::ag::ai::sequence::SequenceAI::processAI_1($allBinaryLayerManager);
    }
}


JR.register('org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAI', org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAI);


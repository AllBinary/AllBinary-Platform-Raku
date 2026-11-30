# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.sequence
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::ai::ArrayAI;
my $jci_SequenceAI;
my $jsf_SequenceAI__SEQUENCE_AI = 'Sequence AI';

class org::allbinary::game::ag::ai::sequence::SequenceAI is org::allbinary::game::ag::ai::ArrayAI {
    has $.jf_index is rw = 0;

    submethod TWEAK() { $jci_SequenceAI or org::allbinary::game::ag::ai::sequence::SequenceAI.jclinit; }

    method jclinit() {
        return if $jci_SequenceAI;
        $jci_SequenceAI = True;
        org::allbinary::game::ag::ai::ArrayAI.jclinit;
    }
    method jsget_SEQUENCE_AI() is rw { $jci_SequenceAI or org::allbinary::game::ag::ai::sequence::SequenceAI.jclinit; $jsf_SequenceAI__SEQUENCE_AI }

    method initFields_SequenceAI() {
        self;
    }
    method jinit_SequenceAI_3($artificialIntelligenceInterfaceArray is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_ArrayAI_3($artificialIntelligenceInterfaceArray, $ownerLayerInterface, $gameInput);
        self.initFields_SequenceAI();
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        self.getArtificialIntelligenceInterface_0()[$!jf_index].processAI_1($allBinaryLayerManager);
    }
    method next_0() {
        JR.inc('INT', $!jf_index, 1);
        my $artificialIntelligenceInterface = self.getSelectedArtificialIntelligenceInterface_0();
        if (($artificialIntelligenceInterface.getId_0() == JR.c('org::allbinary::ai::ArtificialIntelligence').jsget_AI_ID)) {
            my $artificialIntelligenceTransitionInterface = $artificialIntelligenceInterface;
            $artificialIntelligenceTransitionInterface.transition_0();
        }
    }
    method getIndex_0() {
        return $!jf_index;
    }
    method setIndex_1($index is copy) {
        $!jf_index = $index;
    }
    method getSelectedArtificialIntelligenceInterface_0() {
        return self.getArtificialIntelligenceInterface_0()[$!jf_index];
    }
    method getName_0() {
        return $jsf_SequenceAI__SEQUENCE_AI;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.org::allbinary::game::ag::ai::ArrayAI::toString_0());
        $stringBuffer.append_1(' Selected AI: ');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1(self.getSelectedArtificialIntelligenceInterface_0()));
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::ag::ai::sequence::SequenceAI', org::allbinary::game::ag::ai::sequence::SequenceAI);


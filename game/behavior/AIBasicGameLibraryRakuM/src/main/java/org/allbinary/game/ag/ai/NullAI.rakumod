# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::ai::ArtificialIntelligence;
my $jci_NullAI;

class org::allbinary::game::ag::ai::NullAI is org::allbinary::ai::ArtificialIntelligence {

    submethod TWEAK() { $jci_NullAI or org::allbinary::game::ag::ai::NullAI.jclinit; }

    method jclinit() {
        return if $jci_NullAI;
        $jci_NullAI = True;
        org::allbinary::ai::ArtificialIntelligence.jclinit;
    }

    method initFields_NullAI() {
        self;
    }
    method jinit_NullAI_0() {
        self.jinit_ArtificialIntelligence_0();
        self.initFields_NullAI();
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
    }
}


JR.register('org::allbinary::game::ag::ai::NullAI', org::allbinary::game::ag::ai::NullAI);


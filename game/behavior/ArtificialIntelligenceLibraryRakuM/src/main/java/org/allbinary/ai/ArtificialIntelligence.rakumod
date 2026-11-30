# Generated Code Do Not Modify
# package org.allbinary.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::ai::ArtificialIntelligenceInterface;
my $jci_ArtificialIntelligence;
my $jsf_ArtificialIntelligence__AI_ID = 2;
my $jsf_ArtificialIntelligence__instance = Any;

class org::allbinary::ai::ArtificialIntelligence is java::lang::Object does org::allbinary::ai::ArtificialIntelligenceInterface {

    submethod TWEAK() { $jci_ArtificialIntelligence or org::allbinary::ai::ArtificialIntelligence.jclinit; }

    method jclinit() {
        return if $jci_ArtificialIntelligence;
        $jci_ArtificialIntelligence = True;
        $jsf_ArtificialIntelligence__instance = JR.c('org::allbinary::ai::ArtificialIntelligence').new.jinit_ArtificialIntelligence_0();
    }
    method jsget_AI_ID() is rw { $jci_ArtificialIntelligence or org::allbinary::ai::ArtificialIntelligence.jclinit; $jsf_ArtificialIntelligence__AI_ID }
    method jsget_instance() is rw { $jci_ArtificialIntelligence or org::allbinary::ai::ArtificialIntelligence.jclinit; $jsf_ArtificialIntelligence__instance }

    method initFields_ArtificialIntelligence() {
        self;
    }
    method getInstance_0() {
        $jci_ArtificialIntelligence or org::allbinary::ai::ArtificialIntelligence.jclinit;
        return $jsf_ArtificialIntelligence__instance;
    }
    method jinit_ArtificialIntelligence_0() {
        self.jinit_Object_0();
        self.initFields_ArtificialIntelligence();
        self;
    }
    method processAI_1($layerManager is copy) {
    }
    method getId_0() {
        return 1;
    }
}


JR.register('org::allbinary::ai::ArtificialIntelligence', org::allbinary::ai::ArtificialIntelligence);


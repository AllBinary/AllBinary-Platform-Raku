# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_UpDownVectorAIFactory;

class org::allbinary::game::ag::ai::UpDownVectorAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_UpDownVectorAIFactory or org::allbinary::game::ag::ai::UpDownVectorAIFactory.jclinit; }

    method jclinit() {
        return if $jci_UpDownVectorAIFactory;
        $jci_UpDownVectorAIFactory = True;
    }

    method initFields_UpDownVectorAIFactory() {
        self;
    }

    method jinit_UpDownVectorAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_UpDownVectorAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        return JR.c('org::allbinary::game::ag::ai::UpDownVectorAI').new.jinit_UpDownVectorAI_2($ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::UpDownVectorAIFactory', org::allbinary::game::ag::ai::UpDownVectorAIFactory);


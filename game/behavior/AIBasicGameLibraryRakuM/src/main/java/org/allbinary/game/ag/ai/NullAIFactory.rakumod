# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_NullAIFactory;
my $jsf_NullAIFactory__NULL_AI = Any;

class org::allbinary::game::ag::ai::NullAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_NullAIFactory or org::allbinary::game::ag::ai::NullAIFactory.jclinit; }

    method jclinit() {
        return if $jci_NullAIFactory;
        $jci_NullAIFactory = True;
        $jsf_NullAIFactory__NULL_AI = JR.c('org::allbinary::game::ag::ai::NullAI').new.jinit_NullAI_0();
    }
    method jsget_NULL_AI() is rw { $jci_NullAIFactory or org::allbinary::game::ag::ai::NullAIFactory.jclinit; $jsf_NullAIFactory__NULL_AI }

    method initFields_NullAIFactory() {
        self;
    }

    method jinit_NullAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_NullAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        return $jsf_NullAIFactory__NULL_AI;
    }
    method getInstance_0() {
        $jci_NullAIFactory or org::allbinary::game::ag::ai::NullAIFactory.jclinit;
        return $jsf_NullAIFactory__NULL_AI;
    }
}


JR.register('org::allbinary::game::ag::ai::NullAIFactory', org::allbinary::game::ag::ai::NullAIFactory);


# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_KeyPressesAIFactory;

class org::allbinary::game::ag::ai::KeyPressesAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_KeyPressesAIFactory or org::allbinary::game::ag::ai::KeyPressesAIFactory.jclinit; }

    method jclinit() {
        return if $jci_KeyPressesAIFactory;
        $jci_KeyPressesAIFactory = True;
    }

    method initFields_KeyPressesAIFactory() {
        self;
    }

    method jinit_KeyPressesAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_KeyPressesAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        my $isSingleKeyProcessing = JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().isSingleKeyProcessing_0();
        if ($isSingleKeyProcessing) {
            return JR.c('org::allbinary::game::ag::ai::KeyPressesAI').new.jinit_KeyPressesAI_3($hashtable, $ownerLayerInterface, $gameInput);
        } else {
            return JR.c('org::allbinary::game::ag::ai::MultiKeyPressesAI').new.jinit_MultiKeyPressesAI_3($hashtable, $ownerLayerInterface, $gameInput);
        }
    }
}


JR.register('org::allbinary::game::ag::ai::KeyPressesAIFactory', org::allbinary::game::ag::ai::KeyPressesAIFactory);


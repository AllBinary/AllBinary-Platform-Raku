# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_DiveAndDirectionalTrackingAIFactory;

class org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_DiveAndDirectionalTrackingAIFactory or org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAIFactory.jclinit; }

    method jclinit() {
        return if $jci_DiveAndDirectionalTrackingAIFactory;
        $jci_DiveAndDirectionalTrackingAIFactory = True;
    }

    method initFields_DiveAndDirectionalTrackingAIFactory() {
        self;
    }

    method jinit_DiveAndDirectionalTrackingAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_DiveAndDirectionalTrackingAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        my $visitorCanBeNull = $hashtable.get_1(JR.c('org::allbinary::game::ai::BasicAI').jsget_AI_VISITOR);
        if ((!($visitorCanBeNull).defined)) {
            $visitorCanBeNull = JR.c('org::allbinary::game::ag::ai::ThrustAIVisitorFactory').getInstance_0();
        }
        my $hashtable2 = JR.c('org::allbinary::game::ag::ai::BasicProbabilityAIDataFactory').new.jinit_BasicProbabilityAIDataFactory_0().getInstance_0();
        $hashtable2.put_2(JR.c('org::allbinary::game::ai::BasicAI').jsget_AI_VISITOR, JR.c('org::allbinary::game::ag::ai::LastKeyAIVisitorFactory').getInstance_0());
        my $artificialIntelligenceInterface = JR.c('org::allbinary::game::ag::ai::tactical::BasicRandomAIFactory').new.jinit_BasicRandomAIFactory_0().getInstance_3($hashtable2, $ownerLayerInterface, $gameInput);
        return JR.c('org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAI').new.jinit_DiveAndDirectionalTrackingAI_4($ownerLayerInterface, $artificialIntelligenceInterface, $gameInput, $visitorCanBeNull);
    }
}


JR.register('org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAIFactory', org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAIFactory);


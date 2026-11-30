# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.tactical
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_BasicRandomAIFactory;

class org::allbinary::game::ag::ai::tactical::BasicRandomAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_BasicRandomAIFactory or org::allbinary::game::ag::ai::tactical::BasicRandomAIFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicRandomAIFactory;
        $jci_BasicRandomAIFactory = True;
    }

    method initFields_BasicRandomAIFactory() {
        self;
    }

    method jinit_BasicRandomAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicRandomAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        my $visitor = $hashtable.get_1(JR.c('org::allbinary::game::ai::BasicAI').jsget_AI_VISITOR);
        if ((!($visitor).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Visitor Provided'));
        }
        my $inputProbability = $hashtable.get_1(JR.c('org::allbinary::game::ag::ai::InputProbability').jsget_INPUT_PROBABILITY);
        return JR.c('org::allbinary::game::ag::ai::tactical::BasicRandomAI').new.jinit_BasicRandomAI_4($ownerLayerInterface, $gameInput, $inputProbability, $visitor);
    }
}


JR.register('org::allbinary::game::ag::ai::tactical::BasicRandomAIFactory', org::allbinary::game::ag::ai::tactical::BasicRandomAIFactory);


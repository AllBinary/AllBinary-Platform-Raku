# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface;
my $jci_SpinnerAIFactory;

class org::allbinary::game::ag::ai::SpinnerAIFactory is java::lang::Object does org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface {

    submethod TWEAK() { $jci_SpinnerAIFactory or org::allbinary::game::ag::ai::SpinnerAIFactory.jclinit; }

    method jclinit() {
        return if $jci_SpinnerAIFactory;
        $jci_SpinnerAIFactory = True;
    }

    method initFields_SpinnerAIFactory() {
        self;
    }

    method jinit_SpinnerAIFactory_0() {
        self.jinit_Object_0();
        self.initFields_SpinnerAIFactory();
        self;
    }
    method getInstance_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        my $direction = [JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT,];
        return JR.c('org::allbinary::game::ag::ai::SpinnerAI').new.jinit_SpinnerAI_3($direction, $ownerLayerInterface, $gameInput);
    }
}


JR.register('org::allbinary::game::ag::ai::SpinnerAIFactory', org::allbinary::game::ag::ai::SpinnerAIFactory);


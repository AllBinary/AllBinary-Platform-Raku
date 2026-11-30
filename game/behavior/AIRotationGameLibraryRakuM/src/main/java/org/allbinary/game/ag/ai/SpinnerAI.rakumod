# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_SpinnerAI;

class org::allbinary::game::ag::ai::SpinnerAI is org::allbinary::game::ai::BasicAI {
    has $.jf_isEven is rw = False;
    has $.jf_direction is rw = Any;

    submethod TWEAK() { $jci_SpinnerAI or org::allbinary::game::ag::ai::SpinnerAI.jclinit; }

    method jclinit() {
        return if $jci_SpinnerAI;
        $jci_SpinnerAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_SpinnerAI() {
        self;
    }
    method jinit_SpinnerAI_3($direction is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_SpinnerAI();
        $!jf_direction = $direction;
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        if ($!jf_isEven) {
            self.org::allbinary::game::ai::BasicAI::processKeyAI_1($!jf_direction[0]);
            $!jf_isEven = False;
        } else {
            self.org::allbinary::game::ai::BasicAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1);
            $!jf_isEven = True;
        }
    }
}


JR.register('org::allbinary::game::ag::ai::SpinnerAI', org::allbinary::game::ag::ai::SpinnerAI);


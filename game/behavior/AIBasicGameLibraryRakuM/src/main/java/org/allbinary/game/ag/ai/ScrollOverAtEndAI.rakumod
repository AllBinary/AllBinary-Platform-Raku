# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_ScrollOverAtEndAI;

class org::allbinary::game::ag::ai::ScrollOverAtEndAI is org::allbinary::game::ai::BasicAI {

    submethod TWEAK() { $jci_ScrollOverAtEndAI or org::allbinary::game::ag::ai::ScrollOverAtEndAI.jclinit; }

    method jclinit() {
        return if $jci_ScrollOverAtEndAI;
        $jci_ScrollOverAtEndAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_ScrollOverAtEndAI() {
        self;
    }
    method jinit_ScrollOverAtEndAI_2($ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_ScrollOverAtEndAI();
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        my $x = $ownerLayerInterface.getXP_0();
        my $y = $ownerLayerInterface.getYP_0();
        my $width = $ownerLayerInterface.getWidth_0();
        my $height = $ownerLayerInterface.getHeight_0();
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        if (($x > $displayInfo.getLastWidth_0())) {
            $ownerLayerInterface.setPosition_3(0, $y, $ownerLayerInterface.getZP_0());
        }
        if (($y > $displayInfo.getLastHeight_0())) {
            $ownerLayerInterface.setPosition_3($x, 0, $ownerLayerInterface.getZP_0());
        }
        if (($x < JR.i32(-$width))) {
            $ownerLayerInterface.setPosition_3(JR.i32($displayInfo.getLastWidth_0() - $width), $y, $ownerLayerInterface.getZP_0());
        }
        if (($y < JR.i32(-$height))) {
            $ownerLayerInterface.setPosition_3($x, JR.i32($displayInfo.getLastHeight_0() - $height), $ownerLayerInterface.getZP_0());
        }
    }
}


JR.register('org::allbinary::game::ag::ai::ScrollOverAtEndAI', org::allbinary::game::ag::ai::ScrollOverAtEndAI);


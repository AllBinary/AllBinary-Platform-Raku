# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_ScrollOverAtHalfAI;

class org::allbinary::game::ag::ai::ScrollOverAtHalfAI is org::allbinary::game::ai::BasicAI {

    submethod TWEAK() { $jci_ScrollOverAtHalfAI or org::allbinary::game::ag::ai::ScrollOverAtHalfAI.jclinit; }

    method jclinit() {
        return if $jci_ScrollOverAtHalfAI;
        $jci_ScrollOverAtHalfAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_ScrollOverAtHalfAI() {
        self;
    }
    method jinit_ScrollOverAtHalfAI_2($ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_ScrollOverAtHalfAI();
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        my $x = $ownerLayerInterface.getXP_0();
        my $y = $ownerLayerInterface.getYP_0();
        my $halfWidth = $ownerLayerInterface.getHalfWidth_0();
        my $halfHeight = $ownerLayerInterface.getHalfHeight_0();
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        if (($x > JR.i32($displayInfo.getLastWidth_0() - $halfWidth))) {
            $ownerLayerInterface.setPosition_3(JR.i32($halfWidth + 1), $y, $ownerLayerInterface.getZP_0());
        }
        if (($y > JR.i32($displayInfo.getLastHeight_0() - $halfHeight))) {
            $ownerLayerInterface.setPosition_3($x, JR.i32($halfHeight + 1), $ownerLayerInterface.getZP_0());
        }
        if (($x < JR.i32(-$halfWidth))) {
            $ownerLayerInterface.setPosition_3(JR.i32($displayInfo.getLastWidth_0() - $halfWidth), $y, $ownerLayerInterface.getZP_0());
        }
        if (($y < JR.i32(-$halfHeight))) {
            $ownerLayerInterface.setPosition_3($x, JR.i32($displayInfo.getLastHeight_0() - $halfHeight), $ownerLayerInterface.getZP_0());
        }
    }
}


JR.register('org::allbinary::game::ag::ai::ScrollOverAtHalfAI', org::allbinary::game::ag::ai::ScrollOverAtHalfAI);


# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_StopAtEdgeAI;

class org::allbinary::game::ag::ai::StopAtEdgeAI is org::allbinary::game::ai::BasicAI {

    submethod TWEAK() { $jci_StopAtEdgeAI or org::allbinary::game::ag::ai::StopAtEdgeAI.jclinit; }

    method jclinit() {
        return if $jci_StopAtEdgeAI;
        $jci_StopAtEdgeAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_StopAtEdgeAI() {
        self;
    }
    method jinit_StopAtEdgeAI_2($ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_StopAtEdgeAI();
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        my $velocityInterfaceCompositeInterface = ($ownerLayerInterface);
        my $velocityProperties = $velocityInterfaceCompositeInterface.getVelocityProperties_0();
        my $x = $ownerLayerInterface.getXP_0();
        my $y = $ownerLayerInterface.getYP_0();
        my $x2 = $ownerLayerInterface.getX2_0();
        my $y2 = $ownerLayerInterface.getY2_0();
        my $width = $ownerLayerInterface.getWidth_0();
        my $height = $ownerLayerInterface.getHeight_0();
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        if ((JR.i32($x2 + $velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0()) > $displayInfo.getLastWidth_0())) {
            $ownerLayerInterface.setPosition_3(JR.i32($displayInfo.getLastWidth_0() - $width), $y, $ownerLayerInterface.getZP_0());
            $velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0);
        }
        if ((JR.i32($y2 + $velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0()) > $displayInfo.getLastHeight_0())) {
            $ownerLayerInterface.setPosition_3($x, JR.i32($displayInfo.getLastHeight_0() - $height), $ownerLayerInterface.getZP_0());
            $velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
        }
        if ((JR.i32($x + $velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0()) < 0)) {
            $ownerLayerInterface.setPosition_3(0, $y, $ownerLayerInterface.getZP_0());
            $velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0);
        }
        if ((JR.i32($y + $velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0()) < 0)) {
            $ownerLayerInterface.setPosition_3($x, 0, $ownerLayerInterface.getZP_0());
            $velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
        }
    }
}


JR.register('org::allbinary::game::ag::ai::StopAtEdgeAI', org::allbinary::game::ag::ai::StopAtEdgeAI);


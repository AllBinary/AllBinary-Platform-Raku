# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
need org::allbinary::ai::ArtificialIntelligenceTransitionInterface;
my $jci_HorizontaRotationManeuverAI;

class org::allbinary::game::ag::ai::HorizontaRotationManeuverAI is org::allbinary::game::ai::BasicAI does org::allbinary::ai::ArtificialIntelligenceTransitionInterface {
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_currentSpeedDivisor is rw = 0;
    has $.jf_rotationAnimationInterface is rw = Any;
    has $.jf_baseVelocityInterface is rw = Any;
    has $.jf_velocityInterface is rw = Any;

    submethod TWEAK() { $jci_HorizontaRotationManeuverAI or org::allbinary::game::ag::ai::HorizontaRotationManeuverAI.jclinit; }

    method jclinit() {
        return if $jci_HorizontaRotationManeuverAI;
        $jci_HorizontaRotationManeuverAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_HorizontaRotationManeuverAI() {
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstanceAt_2(10, JR.c('java::lang::Integer').jsget_MAX_VALUE);
        $!jf_currentSpeedDivisor = 5;
        self;
    }
    method jinit_HorizontaRotationManeuverAI_2($ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_HorizontaRotationManeuverAI();
        my $rotationAnimationInterfaceCompositeInterface = self.getOwnerLayerInterface_0();
        $!jf_rotationAnimationInterface = $rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface_0();
        my $velocityInterfaceCompositeInterface = self.getOwnerLayerInterface_0();
        $!jf_baseVelocityInterface = $velocityInterfaceCompositeInterface.getVelocityProperties_0();
        $!jf_velocityInterface = $!jf_baseVelocityInterface;
        my $rotationAnimationInterface = $!jf_rotationAnimationInterface;
        my $angleIncrementInfo = $rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
        $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.jf_RIGHT_FRAME.intValue_0());
        self;
    }
    method transition_0() {
        my $rotationAnimationInterface = $!jf_rotationAnimationInterface;
        my $angleIncrementInfo = $rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
        my $rotationAnimationInterfaceCompositeInterface = self.getOwnerLayerInterface_0();
        $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.jf_RIGHT_FRAME.intValue_0());
        my $allbinaryLayer = self.getOwnerLayerInterface_0();
        $allbinaryLayer.setPosition_3($allbinaryLayer.getXP_0(), 1, $allbinaryLayer.getZP_0());
    }
    method processAI_1($allBinaryLayerManager is copy) {
        my $rotationAnimationInterface = ($!jf_rotationAnimationInterface);
        my $angleIncrementInfo = $rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
        my $frame = $!jf_rotationAnimationInterface.getFrame_0();
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        if (((JR.i32($ownerLayerInterface.getXP_0() - $ownerLayerInterface.getWidth_0()) <= 0) && ($frame == $angleIncrementInfo.jf_LEFT_FRAME.intValue_0()))) {
            self.reverse_0();
            self.drop_0();
        }
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        if (((JR.i32($ownerLayerInterface.getX2_0() + $ownerLayerInterface.getWidth_0()) > $displayInfo.getLastWidth_0()) && ($frame == $angleIncrementInfo.jf_RIGHT_FRAME.intValue_0()))) {
            self.reverse_0();
            self.accelerate_0();
            self.drop_0();
        }
        my $index = $!jf_circularIndexUtil.getIndex_0();
        if (((JR.irem($index, $!jf_currentSpeedDivisor) == 0) && (JR.irem($index, 2) == 0))) {
            self.org::allbinary::game::ai::BasicAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_UP);
            $!jf_velocityInterface.limitMaxXYVelocity_1(JR.idiv($!jf_velocityInterface.getMaxForwardVelocity_0(), $!jf_currentSpeedDivisor));
        }
        $!jf_circularIndexUtil.next_0();
        if (($frame == $angleIncrementInfo.jf_LEFT_FRAME.intValue_0())) {
            self.org::allbinary::game::ai::BasicAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0);
        } elsif (($frame == $angleIncrementInfo.jf_RIGHT_FRAME.intValue_0())) {
            self.org::allbinary::game::ai::BasicAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_POUND);
        }
    }
    method reverse_0() {
        my $rotationAnimationInterface = $!jf_rotationAnimationInterface;
        my $angleIncrementInfo = $rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
        my $frame = $!jf_rotationAnimationInterface.getFrame_0();
        if (($frame == $angleIncrementInfo.jf_LEFT_FRAME.intValue_0())) {
            my $rotationAnimationInterfaceCompositeInterface = self.getOwnerLayerInterface_0();
            $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.jf_RIGHT_FRAME.intValue_0());
            $!jf_baseVelocityInterface.zero_0();
        } elsif (($frame == $angleIncrementInfo.jf_RIGHT_FRAME.intValue_0())) {
            my $rotationAnimationInterfaceCompositeInterface = self.getOwnerLayerInterface_0();
            $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.jf_LEFT_FRAME.intValue_0());
            $!jf_baseVelocityInterface.zero_0();
        }
    }
    method accelerate_0() {
        if (($!jf_currentSpeedDivisor > 1)) {
            JR.inc('INT', $!jf_currentSpeedDivisor, -1);
        }
    }
    method drop_0() {
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        my $y = $ownerLayerInterface.getYP_0();
        if ((JR.i32($ownerLayerInterface.getY2_0() + $ownerLayerInterface.getHeight_0()) > $displayInfo.getLastHeight_0())) {
            $y = 0;
        } else {
            $y = JR.i32($y + JR.i32($ownerLayerInterface.getHeight_0() + 1));
        }
        $ownerLayerInterface.setPosition_3($ownerLayerInterface.getXP_0(), $y, $ownerLayerInterface.getZP_0());
    }
    method getId_0() {
        return JR.c('org::allbinary::ai::ArtificialIntelligence').jsget_AI_ID;
    }
}


JR.register('org::allbinary::game::ag::ai::HorizontaRotationManeuverAI', org::allbinary::game::ag::ai::HorizontaRotationManeuverAI);


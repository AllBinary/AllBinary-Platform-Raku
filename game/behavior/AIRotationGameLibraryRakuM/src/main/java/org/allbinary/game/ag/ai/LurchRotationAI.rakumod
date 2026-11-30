# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::ai::tactical::LurchAI;
my $jci_LurchRotationAI;

class org::allbinary::game::ag::ai::LurchRotationAI is org::allbinary::game::ag::ai::tactical::LurchAI {
    has $.jf_rotationAnimationInterface is rw = Any;

    submethod TWEAK() { $jci_LurchRotationAI or org::allbinary::game::ag::ai::LurchRotationAI.jclinit; }

    method jclinit() {
        return if $jci_LurchRotationAI;
        $jci_LurchRotationAI = True;
        org::allbinary::game::ag::ai::tactical::LurchAI.jclinit;
    }

    method initFields_LurchRotationAI() {
        self;
    }
    method jinit_LurchRotationAI_2($ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_LurchAI_2($ownerLayerInterface, $gameInput);
        self.initFields_LurchRotationAI();
        my $rotationAnimationInterfaceCompositeInterface = self.getOwnerLayerInterface_0();
        $!jf_rotationAnimationInterface = $rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface_0();
        self.update_0();
        self;
    }
    method reverse_0() {
        self.org::allbinary::game::ag::ai::tactical::LurchAI::reverse_0();
        self.update_0();
    }
    method update_0() {
        if ((JR.same(self.jf_currentRelativeAngle, 0))) {
            my $rotationAnimationInterface = $!jf_rotationAnimationInterface;
            my $angleIncrementInfo = $rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
            my $rotationAnimationInterfaceCompositeInterface = self.getOwnerLayerInterface_0();
            $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.jf_RIGHT_FRAME.intValue_0());
        } elsif ((JR.same(self.jf_currentRelativeAngle, 180))) {
            my $rotationAnimationInterface = $!jf_rotationAnimationInterface;
            my $angleIncrementInfo = $rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
            my $rotationAnimationInterfaceCompositeInterface = self.getOwnerLayerInterface_0();
            $rotationAnimationInterfaceCompositeInterface.setFrame_1($angleIncrementInfo.jf_LEFT_FRAME.intValue_0());
        }
    }
}


JR.register('org::allbinary::game::ag::ai::LurchRotationAI', org::allbinary::game::ag::ai::LurchRotationAI);


# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.tactical
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_LurchAI;

class org::allbinary::game::ag::ai::tactical::LurchAI is org::allbinary::game::ai::BasicAI {
    has $.jf_currentRelativeAngle is rw = 0;
    has $.jf_currentSpeed is rw = 0;

    submethod TWEAK() { $jci_LurchAI or org::allbinary::game::ag::ai::tactical::LurchAI.jclinit; }

    method jclinit() {
        return if $jci_LurchAI;
        $jci_LurchAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_LurchAI() {
        $!jf_currentRelativeAngle = 0;
        self;
    }
    method jinit_LurchAI_2($ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_LurchAI();
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        if (($!jf_currentSpeed == JR.i32(-1))) {
            $!jf_currentSpeed = 5;
        } else {
            $!jf_currentSpeed = JR.i32(-1);
        }
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        my $x = $ownerLayerInterface.getXP_0();
        if ((JR.i32($ownerLayerInterface.getXP_0() - $!jf_currentSpeed) <= 0)) {
            self.reverse_0();
            self.drop_0();
        }
        if ((JR.i32($ownerLayerInterface.getX2_0() + $!jf_currentSpeed) > JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().getLastWidth_0())) {
            self.reverse_0();
            self.accelerate_0();
            self.drop_0();
        }
        if (($!jf_currentRelativeAngle == 0)) {
            $x = JR.i32($x + $!jf_currentSpeed);
        } elsif (($!jf_currentRelativeAngle == 180)) {
            $x = JR.i32($x - $!jf_currentSpeed);
        }
        $ownerLayerInterface.setPosition_3($x, $ownerLayerInterface.getYP_0(), $ownerLayerInterface.getZP_0());
        if (($!jf_currentRelativeAngle == 0)) {
            self.org::allbinary::game::ai::BasicAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0);
        } elsif (($!jf_currentRelativeAngle == 180)) {
            self.org::allbinary::game::ai::BasicAI::processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_POUND);
        }
    }
    method reverse_0() {
        if (($!jf_currentRelativeAngle == 180)) {
            $!jf_currentRelativeAngle = 0;
        } elsif (($!jf_currentRelativeAngle == 0)) {
            $!jf_currentRelativeAngle = 180;
        }
    }
    method accelerate_0() {
        if (($!jf_currentSpeed < 20)) {
            JR.inc('INT', $!jf_currentSpeed, 1);
        }
    }
    method drop_0() {
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        my $y = $ownerLayerInterface.getYP_0();
        if ((JR.i32($ownerLayerInterface.getY2_0() + $ownerLayerInterface.getHeight_0()) > JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().getLastHeight_0())) {
            $y = 0;
        } else {
            $y = JR.i32($y + JR.i32($ownerLayerInterface.getHeight_0() + 1));
        }
        $ownerLayerInterface.setPosition_3($ownerLayerInterface.getXP_0(), $y, $ownerLayerInterface.getZP_0());
    }
}


JR.register('org::allbinary::game::ag::ai::tactical::LurchAI', org::allbinary::game::ag::ai::tactical::LurchAI);


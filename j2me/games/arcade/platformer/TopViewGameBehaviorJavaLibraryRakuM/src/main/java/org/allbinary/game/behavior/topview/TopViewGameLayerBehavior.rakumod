# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::behavior::GameLayerBehavior;
my $jci_TopViewGameLayerBehavior;

class org::allbinary::game::behavior::topview::TopViewGameLayerBehavior is org::allbinary::game::layer::behavior::GameLayerBehavior {
    has $.jf_maxGravityActionIndex is rw = 0;
    has $.jf_isJumpAction is rw = False;
    has $.jf_isJumpOver is rw = False;
    has $.jf_isFallingWithoutJumpAttempt is rw = False;
    has $.jf_gravityActionIndex is rw = 0;

    submethod TWEAK() { $jci_TopViewGameLayerBehavior or org::allbinary::game::behavior::topview::TopViewGameLayerBehavior.jclinit; }

    method jclinit() {
        return if $jci_TopViewGameLayerBehavior;
        $jci_TopViewGameLayerBehavior = True;
        org::allbinary::game::layer::behavior::GameLayerBehavior.jclinit;
    }

    method initFields_TopViewGameLayerBehavior() {
        $!jf_isJumpAction = True;
        $!jf_isJumpOver = False;
        $!jf_isFallingWithoutJumpAttempt = False;
        $!jf_gravityActionIndex = 0;
        self;
    }
    method jinit_TopViewGameLayerBehavior_1($maxGravityActionIndex is copy) {
        self.jinit_GameLayerBehavior_0();
        self.initFields_TopViewGameLayerBehavior();
        $!jf_maxGravityActionIndex = $maxGravityActionIndex;
        self;
    }
    method gravity_0() {
        if (($!jf_gravityActionIndex == 0)) {
            JR.inc('INT', $!jf_gravityActionIndex, 1);
            $!jf_isFallingWithoutJumpAttempt = True;
        }
    }
    method land_1($velocityProperties is copy) {
        $velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0);
        self.landReset_0();
    }
    method landReset_0() {
        $!jf_gravityActionIndex = 0;
        $!jf_isFallingWithoutJumpAttempt = False;
        $!jf_isJumpAction = True;
        $!jf_isJumpOver = False;
    }
    method up_4($velocityProperties is copy, $acceleration is copy, $jumpBehavior is copy, $accelerationMultiplier is copy) {
        if ((!$!jf_isJumpOver)) {
            if (($!jf_gravityActionIndex < $!jf_maxGravityActionIndex)) {
                my $acceleration2 = JR.i32(JR.i32(-$acceleration.getForward_0()) * $accelerationMultiplier);
                $velocityProperties.getVelocityYBasicDecimalP_0().addint_1($acceleration2);
                $velocityProperties.limitXYToForwardAndReverseMaxVelocity_0();
                JR.inc('INT', $!jf_gravityActionIndex, 1);
            } else {
            }
        } else {
        }
        if ($!jf_isJumpAction) {
            $jumpBehavior.process_0();
            $!jf_isJumpAction = False;
        }
    }
    method inputFrames_1($velocityProperties is copy) {
        if ((($!jf_gravityActionIndex > 0) && ($velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() > 0))) {
            $!jf_isJumpOver = True;
        }
    }
}


JR.register('org::allbinary::game::behavior::topview::TopViewGameLayerBehavior', org::allbinary::game::behavior::topview::TopViewGameLayerBehavior);


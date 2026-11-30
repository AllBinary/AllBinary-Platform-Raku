# Generated Code Do Not Modify
# package org.allbinary.game.physics.velocity
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::physics::velocity::VelocityBehaviorBase;
my $jci_DragVelocityBehavior;
my $jsf_DragVelocityBehavior__instance = Any;

class org::allbinary::game::physics::velocity::DragVelocityBehavior is org::allbinary::game::physics::velocity::VelocityBehaviorBase {

    submethod TWEAK() { $jci_DragVelocityBehavior or org::allbinary::game::physics::velocity::DragVelocityBehavior.jclinit; }

    method jclinit() {
        return if $jci_DragVelocityBehavior;
        $jci_DragVelocityBehavior = True;
        org::allbinary::game::physics::velocity::VelocityBehaviorBase.jclinit;
        $jsf_DragVelocityBehavior__instance = JR.c('org::allbinary::game::physics::velocity::DragVelocityBehavior').new.jinit_DragVelocityBehavior_0();
    }
    method jsget_instance() is rw { $jci_DragVelocityBehavior or org::allbinary::game::physics::velocity::DragVelocityBehavior.jclinit; $jsf_DragVelocityBehavior__instance }

    method initFields_DragVelocityBehavior() {
        self;
    }

    method jinit_DragVelocityBehavior_0() {
        self.jinit_VelocityBehaviorBase_0();
        self.initFields_DragVelocityBehavior();
        self;
    }
    method reduce_3($velocityProperties is copy, $nominator is copy, $denominator is copy) {
        if (($velocityProperties.getVelocityXBasicDecimalP_0().getUnscaled_0() != 0)) {
            my $basicDecimal = $velocityProperties.getVelocityXBasicDecimalP_0();
            $basicDecimal.multiplyint_1($nominator);
            $basicDecimal.divideint_1($denominator);
        }
        if (($velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() != 0)) {
            my $basicDecimal = $velocityProperties.getVelocityYBasicDecimalP_0();
            $basicDecimal.multiplyint_1($nominator);
            $basicDecimal.divideint_1($denominator);
        }
    }
    method reduceX_3($velocityProperties is copy, $nominator is copy, $denominator is copy) {
        my $basicDecimal = $velocityProperties.getVelocityXBasicDecimalP_0();
        if (($basicDecimal.getUnscaled_0() != 0)) {
            $basicDecimal.multiplyint_1($nominator);
            $basicDecimal.divideint_1($denominator);
        }
    }
    method reduceY_3($velocityProperties is copy, $nominator is copy, $denominator is copy) {
        if (($velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() != 0)) {
            my $basicDecimal = $velocityProperties.getVelocityYBasicDecimalP_0();
            $basicDecimal.multiplyint_1($nominator);
            $basicDecimal.divideint_1($denominator);
        }
    }
}


JR.register('org::allbinary::game::physics::velocity::DragVelocityBehavior', org::allbinary::game::physics::velocity::DragVelocityBehavior);


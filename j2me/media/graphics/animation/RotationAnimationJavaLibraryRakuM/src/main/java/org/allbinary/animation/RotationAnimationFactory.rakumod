# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
my $jci_RotationAnimationFactory;

class org::allbinary::animation::RotationAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {
    has $.jf_totalAngle is rw = 0;
    has $.jf_angleIncrement is rw = 0;

    submethod TWEAK() { $jci_RotationAnimationFactory or org::allbinary::animation::RotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_RotationAnimationFactory;
        $jci_RotationAnimationFactory = True;
    }

    method initFields_RotationAnimationFactory() {
        self;
    }
    method createFactory_0() {
        $jci_RotationAnimationFactory or org::allbinary::animation::RotationAnimationFactory.jclinit;
        my $totalAngle = JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE;
        return JR.c('org::allbinary::animation::RotationAnimationFactory').new.jinit_RotationAnimationFactory_2($totalAngle, JR.i16((JR.idiv($totalAngle, JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().getGameControlFidelity_0()))));
    }
    method jinit_RotationAnimationFactory_2($totalAngle is copy, $angleIncrement is copy) {
        self.jinit_Object_0();
        self.initFields_RotationAnimationFactory();
        $!jf_totalAngle = $totalAngle;
        $!jf_angleIncrement = $angleIncrement;
        self;
    }
    method getInstance_1($instanceId is copy) {
        return JR.c('org::allbinary::animation::NullRotationAnimation').createTotalAngle_3(JR.c('org::allbinary::math::AngleInfo').getInstance_1($!jf_angleIncrement), $!jf_totalAngle, JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0());
    }
    method getInstanceAnimation_1($animationInterface is copy) {
        return JR.c('org::allbinary::animation::NullRotationAnimation').createTotalAngle_3(JR.c('org::allbinary::math::AngleInfo').getInstance_1($!jf_angleIncrement), $!jf_totalAngle, JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0());
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::RotationAnimationFactory', org::allbinary::animation::RotationAnimationFactory);


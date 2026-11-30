# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_PooledImageArrayRotationAnimationFactory;

class org::allbinary::animation::image::PooledImageArrayRotationAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_allBinaryImageRotationAnimationInfo is rw = Any;
    has $.jf_animationBehaviorFactory is rw = Any;

    submethod TWEAK() { $jci_PooledImageArrayRotationAnimationFactory or org::allbinary::animation::image::PooledImageArrayRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_PooledImageArrayRotationAnimationFactory;
        $jci_PooledImageArrayRotationAnimationFactory = True;
    }

    method initFields_PooledImageArrayRotationAnimationFactory() {
        $!jf_allBinaryImageRotationAnimationInfo = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
        self;
    }
    method createFactory_2($image is copy, $animationBehaviorFactory is copy) {
        $jci_PooledImageArrayRotationAnimationFactory or org::allbinary::animation::image::PooledImageArrayRotationAnimationFactory.jclinit;
        my $totalAngle = JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE;
        my $angleIncrement = (JR.idiv($totalAngle, JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().getGameControlFidelity_0()));
        return JR.c('org::allbinary::animation::image::PooledImageArrayRotationAnimationFactory').new.jinit_PooledImageArrayRotationAnimationFactory_7($image, $image.getWidth_0(), $image.getHeight_0(), JR.i32(-(JR.shr($image.getWidth_0(), 2))), JR.i32(-(JR.shr($image.getHeight_0(), 2))), $angleIncrement, $animationBehaviorFactory);
    }
    method createDXY_4($image is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        $jci_PooledImageArrayRotationAnimationFactory or org::allbinary::animation::image::PooledImageArrayRotationAnimationFactory.jclinit;
        my $totalAngle = JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE;
        my $angleIncrement = (JR.idiv($totalAngle, JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().getGameControlFidelity_0()));
        return JR.c('org::allbinary::animation::image::PooledImageArrayRotationAnimationFactory').new.jinit_PooledImageArrayRotationAnimationFactory_7($image, $image.getWidth_0(), $image.getHeight_0(), $dx, $dy, $angleIncrement, $animationBehaviorFactory);
    }
    method jinit_PooledImageArrayRotationAnimationFactory_7($image is copy, $width is copy, $height is copy, $dx is copy, $dy is copy, $angleIncrement is copy, $animationBehaviorFactory is copy) {
        self.jinit_Object_0();
        self.initFields_PooledImageArrayRotationAnimationFactory();
        $!jf_animationBehaviorFactory = $animationBehaviorFactory;
        my $totalAngle = JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE;
        my $imageArray = JR.c('org::allbinary::media::image::ImageToRotationImageArrayUtil').getInstance_0().generate_3($image, $angleIncrement, $totalAngle);
        $!jf_allBinaryImageRotationAnimationInfo = JR.c('org::allbinary::animation::image::ImageArrayRotationAnimationInfo').new.jinit_ImageArrayRotationAnimationInfo_5($imageArray, $angleIncrement, $totalAngle, $dx, $dy);
        self;
    }
    method getInstance_1($instanceId is copy) {
        return JR.c('org::allbinary::animation::image::AdjustedImageArrayRotationAnimation').createAdjustedImageArrayRotationAnimationInfo_2($!jf_allBinaryImageRotationAnimationInfo, $!jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::image::PooledImageArrayRotationAnimationFactory', org::allbinary::animation::image::PooledImageArrayRotationAnimationFactory);


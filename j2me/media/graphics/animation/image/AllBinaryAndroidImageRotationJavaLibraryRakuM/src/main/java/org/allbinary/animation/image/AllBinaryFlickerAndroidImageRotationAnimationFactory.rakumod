# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_AllBinaryFlickerAndroidImageRotationAnimationFactory;

class org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_image is rw = Any;
    has $.jf_angleIncrement is rw = 0;
    has $.jf_animationBehaviorFactory is rw = Any;

    submethod TWEAK() { $jci_AllBinaryFlickerAndroidImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryFlickerAndroidImageRotationAnimationFactory;
        $jci_AllBinaryFlickerAndroidImageRotationAnimationFactory = True;
    }

    method initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory() {
        $!jf_image = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
        self;
    }
    method jinit_AllBinaryFlickerAndroidImageRotationAnimationFactory_5($image is copy, $width is copy, $height is copy, $angleIncrement is copy, $animationBehaviorFactory is copy) {
        self.jinit_Object_0();
        self.initFields_AllBinaryFlickerAndroidImageRotationAnimationFactory();
        self.setImage_1($image);
        $!jf_angleIncrement = $angleIncrement;
        $!jf_animationBehaviorFactory = $animationBehaviorFactory;
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $image = JR.c('org::allbinary::media::image::ImageCopyUtil').getInstance_0().createImage_1(self.getImage_0());
        return JR.c('org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation').new.jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(self.getImage_0(), $image, JR.c('org::allbinary::math::AngleInfo').getInstance_1($!jf_angleIncrement), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, $!jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
    method getAngleIncrement_0() {
        return $!jf_angleIncrement;
    }
    method setImage_1($image is copy) {
        $!jf_image = $image;
    }
    method getImage_0() {
        return $!jf_image;
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimationFactory', org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimationFactory);


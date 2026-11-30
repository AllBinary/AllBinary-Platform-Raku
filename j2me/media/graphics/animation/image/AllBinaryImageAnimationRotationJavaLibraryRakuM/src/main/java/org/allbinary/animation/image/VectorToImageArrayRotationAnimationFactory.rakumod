# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_VectorToImageArrayRotationAnimationFactory;

class org::allbinary::animation::image::VectorToImageArrayRotationAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {
    has $.jf_imageArray is rw = Any;
    has $.jf_angleIncrement is rw = 0;

    submethod TWEAK() { $jci_VectorToImageArrayRotationAnimationFactory or org::allbinary::animation::image::VectorToImageArrayRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_VectorToImageArrayRotationAnimationFactory;
        $jci_VectorToImageArrayRotationAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_VectorToImageArrayRotationAnimationFactory() {
        $!jf_imageArray = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE_ARRAY;
        self;
    }
    method jinit_VectorToImageArrayRotationAnimationFactory_3($vectorInfo is copy, $basicColor is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7(JR.c('org::allbinary::image::AnimationFrameToImageUtil').getInstance_0().getInstanceTranslate_3($vectorInfo.getWidth_0(), $vectorInfo.getHeight_0(), JR.c('org::allbinary::animation::VectorAnimation').createVectorAnimation_3($vectorInfo.getPoints_0(), $basicColor, $animationBehaviorFactory.getOrCreateInstance_0())), JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), 0, 0, 0, 0, $animationBehaviorFactory);
        self.initFields_VectorToImageArrayRotationAnimationFactory();
        self.init_0();
        self;
    }
    method init_0() {
        my $angleFactory = JR.c('org::allbinary::math::AngleFactory').getInstance_0();
        $!jf_angleIncrement = JR.idiv($angleFactory.jf_TOTAL_ANGLE, JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().getGameControlFidelity_0());
        $!jf_imageArray = JR.c('org::allbinary::media::image::ImageToRotationImageArrayUtil').getInstance_0().generate_3(self.getImage_0(), self.getAngleIncrement_0(), $angleFactory.jf_TOTAL_ANGLE);
    }
    method getInstance_1($instanceId is copy) {
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            return JR.c('org::allbinary::animation::image::AdjustedImageArrayRotationAnimation').new.jinit_AdjustedImageArrayRotationAnimation_6($!jf_imageArray, JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.i16(self.getAngleIncrement_0())), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::AdjustedImageArrayRotationAnimation').createAnimation_4($!jf_imageArray, JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.i16($!jf_angleIncrement)), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    method getAngleIncrement_0() {
        return $!jf_angleIncrement;
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::image::VectorToImageArrayRotationAnimationFactory', org::allbinary::animation::image::VectorToImageArrayRotationAnimationFactory);


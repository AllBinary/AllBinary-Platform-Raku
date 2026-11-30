# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_ImageRotationAnimationFactory;

class org::allbinary::animation::image::ImageRotationAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {
    has $.jf_angleIncrement is rw = 0;

    submethod TWEAK() { $jci_ImageRotationAnimationFactory or org::allbinary::animation::image::ImageRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_ImageRotationAnimationFactory;
        $jci_ImageRotationAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_ImageRotationAnimationFactory() {
        self;
    }
    method jinit_ImageRotationAnimationFactory_7($image is copy, $width is copy, $height is copy, $dx is copy, $dy is copy, $angleIncrement is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory);
        self.initFields_ImageRotationAnimationFactory();
        $!jf_angleIncrement = $angleIncrement;
        self.jf_animationFactoryInitializationVisitor.jf_dx = $dx;
        self.jf_animationFactoryInitializationVisitor.jf_dy = $dy;
        self;
    }
    method getInstance_1($instanceId is copy) {
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            self.jf_animationFactoryImageScaleUtil.processAdjust_1(self);
            return JR.c('org::allbinary::animation::image::AdjustedImageBaseRotationAnimation').new.jinit_AdjustedImageBaseRotationAnimation_6(self.getImage_0(), JR.c('org::allbinary::math::AngleInfo').getInstance_1($!jf_angleIncrement), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::ImageBaseRotationAnimation').new.jinit_ImageBaseRotationAnimation_4(self.getImage_0(), JR.c('org::allbinary::math::AngleInfo').getInstance_1($!jf_angleIncrement), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    method getAngleIncrementP_0() {
        return $!jf_angleIncrement;
    }
}


JR.register('org::allbinary::animation::image::ImageRotationAnimationFactory', org::allbinary::animation::image::ImageRotationAnimationFactory);


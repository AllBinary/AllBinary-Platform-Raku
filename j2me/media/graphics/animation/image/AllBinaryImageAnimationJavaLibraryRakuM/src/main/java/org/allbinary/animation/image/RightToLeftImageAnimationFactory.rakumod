# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_RightToLeftImageAnimationFactory;

class org::allbinary::animation::image::RightToLeftImageAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {

    submethod TWEAK() { $jci_RightToLeftImageAnimationFactory or org::allbinary::animation::image::RightToLeftImageAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_RightToLeftImageAnimationFactory;
        $jci_RightToLeftImageAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_RightToLeftImageAnimationFactory() {
        self;
    }
    method jinit_RightToLeftImageAnimationFactory_4($image is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $image.getWidth_0(), $image.getHeight_0(), $dx, $dy, $animationBehaviorFactory);
        self.initFields_RightToLeftImageAnimationFactory();
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $scaledImage = self.jf_animationFactoryImageScaleUtil.createImage_5(self.getImage_0(), self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            self.jf_animationFactoryImageScaleUtil.processAdjust_1(self);
            return JR.c('org::allbinary::animation::image::AdjustedRightToLeftImageAnimation').new.jinit_AdjustedRightToLeftImageAnimation_4($scaledImage, self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::RightToLeftImageAnimation').new.jinit_RightToLeftImageAnimation_2($scaledImage, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
}


JR.register('org::allbinary::animation::image::RightToLeftImageAnimationFactory', org::allbinary::animation::image::RightToLeftImageAnimationFactory);


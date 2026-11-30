# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_LeftToRightImageAnimationFactory;

class org::allbinary::animation::image::LeftToRightImageAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {

    submethod TWEAK() { $jci_LeftToRightImageAnimationFactory or org::allbinary::animation::image::LeftToRightImageAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_LeftToRightImageAnimationFactory;
        $jci_LeftToRightImageAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_LeftToRightImageAnimationFactory() {
        self;
    }
    method jinit_LeftToRightImageAnimationFactory_5($image is copy, $sequenceArray is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, $sequenceArray, $image.getWidth_0(), $image.getHeight_0(), $dx, $dy, $animationBehaviorFactory);
        self.initFields_LeftToRightImageAnimationFactory();
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $scaledImage = self.jf_animationFactoryImageScaleUtil.createImage_5(self.getImage_0(), self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            self.jf_animationFactoryImageScaleUtil.processAdjust_1(self);
            return JR.c('org::allbinary::animation::image::AdjustedLeftToRightImageAnimation').new.jinit_AdjustedLeftToRightImageAnimation_5($scaledImage, self.getSequenceArray_0(), self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::LeftToRightImageAnimation').new.jinit_LeftToRightImageAnimation_3($scaledImage, self.getSequenceArray_0(), self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
}


JR.register('org::allbinary::animation::image::LeftToRightImageAnimationFactory', org::allbinary::animation::image::LeftToRightImageAnimationFactory);


# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_ImageAnimationFactory;

class org::allbinary::animation::image::ImageAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {

    submethod TWEAK() { $jci_ImageAnimationFactory or org::allbinary::animation::image::ImageAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_ImageAnimationFactory;
        $jci_ImageAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_ImageAnimationFactory() {
        self;
    }
    method createFactory_1($image is copy) {
        $jci_ImageAnimationFactory or org::allbinary::animation::image::ImageAnimationFactory.jclinit;
        return JR.c('org::allbinary::animation::image::ImageAnimationFactory').new.jinit_ImageAnimationFactory_6($image, $image.getWidth_0(), $image.getHeight_0(), 0, 0, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0());
    }
    method jinit_ImageAnimationFactory_6($image is copy, $width is copy, $height is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $width, $height, $dx, $dy, $animationBehaviorFactory);
        self.initFields_ImageAnimationFactory();
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $scaledImage = self.jf_animationFactoryImageScaleUtil.createImage_5(self.getImage_0(), self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        my $openGLUtil = JR.c('org::allbinary::graphics::opengles::OpenGLUtil').getInstance_0();
        $scaledImage = $openGLUtil.addImage_1($scaledImage);
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            self.jf_animationFactoryImageScaleUtil.processAdjust_1(self);
            return JR.c('org::allbinary::animation::image::AdjustedImageAnimation').new.jinit_AdjustedImageAnimation_4($scaledImage, self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::ImageAnimation').new.jinit_ImageAnimation_2($scaledImage, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
}


JR.register('org::allbinary::animation::image::ImageAnimationFactory', org::allbinary::animation::image::ImageAnimationFactory);


# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_TopToBottomImageAnimationFactory;

class org::allbinary::animation::image::TopToBottomImageAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {

    submethod TWEAK() { $jci_TopToBottomImageAnimationFactory or org::allbinary::animation::image::TopToBottomImageAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_TopToBottomImageAnimationFactory;
        $jci_TopToBottomImageAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_TopToBottomImageAnimationFactory() {
        self;
    }
    method jinit_TopToBottomImageAnimationFactory_3($image is copy, $sequenceArray is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, $sequenceArray, $image.getWidth_0(), $image.getHeight_0(), 0, 0, $animationBehaviorFactory);
        self.initFields_TopToBottomImageAnimationFactory();
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $scaledImage = self.jf_animationFactoryImageScaleUtil.createImage_5(self.getImage_0(), self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        return JR.c('org::allbinary::animation::image::TopToBottomImageAnimation').new.jinit_TopToBottomImageAnimation_3($scaledImage, self.getSequenceArray_0(), self.jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
}


JR.register('org::allbinary::animation::image::TopToBottomImageAnimationFactory', org::allbinary::animation::image::TopToBottomImageAnimationFactory);


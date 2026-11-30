# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_BottomToTopImageAnimationFactory;

class org::allbinary::animation::image::BottomToTopImageAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {

    submethod TWEAK() { $jci_BottomToTopImageAnimationFactory or org::allbinary::animation::image::BottomToTopImageAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_BottomToTopImageAnimationFactory;
        $jci_BottomToTopImageAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_BottomToTopImageAnimationFactory() {
        self;
    }
    method jinit_BottomToTopImageAnimationFactory_2($image is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $image.getWidth_0(), $image.getHeight_0(), 0, 0, $animationBehaviorFactory);
        self.initFields_BottomToTopImageAnimationFactory();
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $scaledImage = self.jf_animationFactoryImageScaleUtil.createImage_5(self.getImage_0(), self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        return JR.c('org::allbinary::animation::image::BottomToTopImageAnimation').new.jinit_BottomToTopImageAnimation_2($scaledImage, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
}


JR.register('org::allbinary::animation::image::BottomToTopImageAnimationFactory', org::allbinary::animation::image::BottomToTopImageAnimationFactory);


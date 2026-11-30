# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_AllBinaryHTMLImageRotationAnimationFactory;

class org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {
    has $.jf_angleIncrement is rw = 0;

    submethod TWEAK() { $jci_AllBinaryHTMLImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryHTMLImageRotationAnimationFactory;
        $jci_AllBinaryHTMLImageRotationAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_AllBinaryHTMLImageRotationAnimationFactory() {
        self;
    }
    method createFactoryADXY_7($image is copy, $width is copy, $height is copy, $dx is copy, $dy is copy, $angleIncrement is copy, $animationBehaviorFactory is copy) {
        $jci_AllBinaryHTMLImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimationFactory.jclinit;
        my $htmlImageRotationAnimationFactory = JR.c('org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimationFactory').new.jinit_AllBinaryHTMLImageRotationAnimationFactory_5($image, $width, $height, $angleIncrement, $animationBehaviorFactory);
        $htmlImageRotationAnimationFactory.init_2($dx, $dy);
        return $htmlImageRotationAnimationFactory;
    }
    method jinit_AllBinaryHTMLImageRotationAnimationFactory_5($image is copy, $width is copy, $height is copy, $angleIncrement is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory);
        self.initFields_AllBinaryHTMLImageRotationAnimationFactory();
        $!jf_angleIncrement = $angleIncrement;
        self;
    }
    method init_2($dx is copy, $dy is copy) {
        self.jf_animationFactoryInitializationVisitor.jf_dx = $dx;
        self.jf_animationFactoryInitializationVisitor.jf_dy = $dy;
        self.jf_animationFactoryInitializationVisitor.jf_originalDx = $dx;
        self.jf_animationFactoryInitializationVisitor.jf_originalDy = $dy;
    }
    method getInstance_1($instanceId is copy) {
        my $scaledImage = self.jf_animationFactoryImageScaleUtil.createImage_5(self.getImage_0(), self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        my $copyOfScaledImage = JR.c('org::allbinary::media::image::ImageCopyUtil').getInstance_0().createImage_1($scaledImage);
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            self.jf_animationFactoryImageScaleUtil.processAdjust_1(self);
            return JR.c('org::allbinary::animation::image::AllBinaryAdjustedHTMLImageRotationAnimation').new.jinit_AllBinaryAdjustedHTMLImageRotationAnimation_7($scaledImage, $copyOfScaledImage, JR.c('org::allbinary::math::AngleInfo').getInstance_1(self.getAngleIncrement_0()), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation').new.jinit_AllBinaryHTMLImageRotationAnimation_5($scaledImage, $copyOfScaledImage, JR.c('org::allbinary::math::AngleInfo').getInstance_1($!jf_angleIncrement), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    method getAngleIncrement_0() {
        return $!jf_angleIncrement;
    }
}


JR.register('org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimationFactory', org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimationFactory);


# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_AllBinaryJ2SEImageRotationAnimationFactory;

class org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {
    has $.jf_angleIncrementP is rw = 0;
    has $.jf_resizeCanvasForRotation is rw = False;

    submethod TWEAK() { $jci_AllBinaryJ2SEImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryJ2SEImageRotationAnimationFactory;
        $jci_AllBinaryJ2SEImageRotationAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_AllBinaryJ2SEImageRotationAnimationFactory() {
        self;
    }
    method createDXY_8($image is copy, $width is copy, $height is copy, $dx is copy, $dy is copy, $angleIncrement is copy, $animationBehaviorFactory is copy, $resizeCanvasForRotation is copy) {
        $jci_AllBinaryJ2SEImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory.jclinit;
        my $imageRotationAnimationFactory = JR.c('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory').new.jinit_AllBinaryJ2SEImageRotationAnimationFactory_6($image, $width, $height, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation);
        $imageRotationAnimationFactory.jf_animationFactoryInitializationVisitor.jf_dx = $dx;
        $imageRotationAnimationFactory.jf_animationFactoryInitializationVisitor.jf_dy = $dy;
        $imageRotationAnimationFactory.jf_animationFactoryInitializationVisitor.jf_originalDx = $dx;
        $imageRotationAnimationFactory.jf_animationFactoryInitializationVisitor.jf_originalDy = $dy;
        return $imageRotationAnimationFactory;
    }
    method jinit_AllBinaryJ2SEImageRotationAnimationFactory_6($image is copy, $width is copy, $height is copy, $angleIncrement is copy, $animationBehaviorFactory is copy, $resizeCanvasForRotation is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory);
        self.initFields_AllBinaryJ2SEImageRotationAnimationFactory();
        $!jf_angleIncrementP = $angleIncrement;
        $!jf_resizeCanvasForRotation = $resizeCanvasForRotation;
        self;
    }
    method getCanvasImage_0() {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if (($!jf_resizeCanvasForRotation && (!$features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL)))) {
            return JR.c('org::allbinary::media::image::ImageCopyUtil').getInstance_0().createImageScale_3(self.getImage_0(), JR.f32(1.44e0), False);
        } else {
            return self.getImage_0();
        }
    }
    method getInstance_1($instanceId is copy) {
        my $imageCopyUtil = JR.c('org::allbinary::media::image::ImageCopyUtil').getInstance_0();
        my $canvasImage = self.getCanvasImage_0();
        my $scaledImage = self.jf_animationFactoryImageScaleUtil.createImage_5($canvasImage, self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        my $openGLUtil = JR.c('org::allbinary::graphics::opengles::OpenGLUtil').getInstance_0();
        $scaledImage = $openGLUtil.addImage_1($scaledImage);
        my $copyOfScaledImage = $imageCopyUtil.createImageForRotation_1($scaledImage);
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            self.jf_animationFactoryImageScaleUtil.processAdjust_1(self);
            return JR.c('org::allbinary::animation::image::AllBinaryAdjustedJ2SEImageRotationAnimation').new.jinit_AllBinaryAdjustedJ2SEImageRotationAnimation_7($scaledImage, $copyOfScaledImage, JR.c('org::allbinary::math::AngleInfo').getInstance_1($!jf_angleIncrementP), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation').new.jinit_AllBinaryJ2SEImageRotationAnimation_5($scaledImage, $copyOfScaledImage, JR.c('org::allbinary::math::AngleInfo').getInstance_1($!jf_angleIncrementP), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    method getAngleIncrement_0() {
        return $!jf_angleIncrementP;
    }
}


JR.register('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory', org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory);


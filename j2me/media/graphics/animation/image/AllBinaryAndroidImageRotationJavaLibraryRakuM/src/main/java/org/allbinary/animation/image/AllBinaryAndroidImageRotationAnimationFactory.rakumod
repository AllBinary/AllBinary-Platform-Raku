# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_AllBinaryAndroidImageRotationAnimationFactory;

class org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {
    has $.jf_angleIncrement is rw = 0;
    has $.jf_resizeCanvasForRotation is rw = False;

    submethod TWEAK() { $jci_AllBinaryAndroidImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryAndroidImageRotationAnimationFactory;
        $jci_AllBinaryAndroidImageRotationAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_AllBinaryAndroidImageRotationAnimationFactory() {
        self;
    }
    method createFactory_4($image is copy, $width is copy, $height is copy, $animationBehaviorFactory is copy) {
        $jci_AllBinaryAndroidImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory.jclinit;
        return JR.c('org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory').new.jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $width, $height, JR.i16((JR.idiv(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().getGameControlFidelity_0()))), $animationBehaviorFactory, False);
    }
    method createFactoryA_5($image is copy, $width is copy, $height is copy, $angleIncrement is copy, $animationBehaviorFactory is copy) {
        $jci_AllBinaryAndroidImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory.jclinit;
        return JR.c('org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory').new.jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $width, $height, $angleIncrement, $animationBehaviorFactory, False);
    }
    method createFactoryU_2($image is copy, $animationBehaviorFactory is copy) {
        $jci_AllBinaryAndroidImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory.jclinit;
        my $androidImageRotationAnimationFactory = JR.c('org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory').new.jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $image.getWidth_0(), $image.getHeight_0(), JR.i16((JR.idiv(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().getGameControlFidelity_0()))), $animationBehaviorFactory, False);
        $androidImageRotationAnimationFactory.init_2(JR.i32(-(JR.shr($image.getWidth_0(), 2))), JR.i32(-(JR.shr($image.getHeight_0(), 2))));
        return $androidImageRotationAnimationFactory;
    }
    method createFactoryDXYU_4($image is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        $jci_AllBinaryAndroidImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory.jclinit;
        my $androidImageRotationAnimationFactory = JR.c('org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory').new.jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $image.getWidth_0(), $image.getHeight_0(), JR.i16((JR.idiv(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().getGameControlFidelity_0()))), $animationBehaviorFactory, False);
        $androidImageRotationAnimationFactory.init_2($dx, $dy);
        return $androidImageRotationAnimationFactory;
    }
    method createFactoryADXY_8($image is copy, $width is copy, $height is copy, $dx is copy, $dy is copy, $angleIncrement is copy, $animationBehaviorFactory is copy, $resizeCanvasForRotation is copy) {
        $jci_AllBinaryAndroidImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory.jclinit;
        my $androidImageRotationAnimationFactory = JR.c('org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory').new.jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $width, $height, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation);
        $androidImageRotationAnimationFactory.init_2($dx, $dy);
        return $androidImageRotationAnimationFactory;
    }
    method init_2($dx is copy, $dy is copy) {
        self.jf_animationFactoryInitializationVisitor.jf_dx = $dx;
        self.jf_animationFactoryInitializationVisitor.jf_dy = $dy;
        self.jf_animationFactoryInitializationVisitor.jf_originalDx = $dx;
        self.jf_animationFactoryInitializationVisitor.jf_originalDy = $dy;
    }
    method jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image is copy, $width is copy, $height is copy, $angleIncrement is copy, $animationBehaviorFactory is copy, $resizeCanvasForRotation is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory);
        self.initFields_AllBinaryAndroidImageRotationAnimationFactory();
        $!jf_angleIncrement = $angleIncrement;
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
        my $canvasImage = self.getCanvasImage_0();
        my $scaledImage = self.jf_animationFactoryImageScaleUtil.createImage_5($canvasImage, self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        my $copyOfScaledImage = JR.c('org::allbinary::media::image::ImageCopyUtil').getInstance_0().createImage_1($scaledImage);
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            self.jf_animationFactoryImageScaleUtil.processAdjust_1(self);
            return JR.c('org::allbinary::animation::image::AllBinaryAdjustedAndroidImageRotationAnimation').new.jinit_AllBinaryAdjustedAndroidImageRotationAnimation_7($scaledImage, $copyOfScaledImage, JR.c('org::allbinary::math::AngleInfo').getInstance_1($!jf_angleIncrement), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation').new.jinit_AllBinaryFlickerAndroidImageRotationAnimation_5($scaledImage, $copyOfScaledImage, JR.c('org::allbinary::math::AngleInfo').getInstance_1($!jf_angleIncrement), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
}


JR.register('org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory', org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory);


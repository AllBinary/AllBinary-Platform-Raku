# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_AllBinaryArrayImageRotationAnimationFactory;

class org::allbinary::animation::image::AllBinaryArrayImageRotationAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {
    has $.jf_imageArray is rw = Any;
    has $.jf_angleIncrement is rw = 0;

    submethod TWEAK() { $jci_AllBinaryArrayImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryArrayImageRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryArrayImageRotationAnimationFactory;
        $jci_AllBinaryArrayImageRotationAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_AllBinaryArrayImageRotationAnimationFactory() {
        $!jf_imageArray = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE_ARRAY;
        self;
    }
    method createFactory_3($image is copy, $dx is copy, $dy is copy) {
        $jci_AllBinaryArrayImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryArrayImageRotationAnimationFactory.jclinit;
        my $arrayImageRotationAnimationFactory = JR.c('org::allbinary::animation::image::AllBinaryArrayImageRotationAnimationFactory').new.jinit_AllBinaryArrayImageRotationAnimationFactory_5($image, $image.getWidth_0(), $image.getHeight_0(), JR.idiv(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().getGameControlFidelity_0()), JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0());
        $arrayImageRotationAnimationFactory.initDXY_2($dx, $dy);
        return $arrayImageRotationAnimationFactory;
    }
    method createFactoryA_4($image is copy, $dx is copy, $dy is copy, $angleIncrement is copy) {
        $jci_AllBinaryArrayImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryArrayImageRotationAnimationFactory.jclinit;
        my $arrayImageRotationAnimationFactory = JR.c('org::allbinary::animation::image::AllBinaryArrayImageRotationAnimationFactory').new.jinit_AllBinaryArrayImageRotationAnimationFactory_5($image, $image.getWidth_0(), $image.getHeight_0(), $angleIncrement, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0());
        $arrayImageRotationAnimationFactory.initDXY_2($dx, $dy);
        return $arrayImageRotationAnimationFactory;
    }
    method jinit_AllBinaryArrayImageRotationAnimationFactory_5($image is copy, $width is copy, $height is copy, $angleIncrement is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory);
        self.initFields_AllBinaryArrayImageRotationAnimationFactory();
        $!jf_angleIncrement = $angleIncrement;
        self.init_0();
        self;
    }
    method init_0() {
        self.setImageArray_1(JR.c('org::allbinary::media::image::ImageToRotationImageArrayUtil').getInstance_0().generate_3(self.getImage_0(), self.getAngleIncrement_0(), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE));
    }
    method initDXY_2($dx is copy, $dy is copy) {
        self.jf_animationFactoryInitializationVisitor.jf_dx = $dx;
        self.jf_animationFactoryInitializationVisitor.jf_dy = $dy;
        self.jf_animationFactoryInitializationVisitor.jf_originalDx = $dx;
        self.jf_animationFactoryInitializationVisitor.jf_originalDy = $dy;
    }
    method getInstance_1($instanceId is copy) {
        my $scaledImageArray = JR.newArray($!jf_imageArray.elems, Any);
        my $size = $scaledImageArray.elems;
        my $image = self.getImage_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $scaledImageArray[$index] = self.jf_animationFactoryImageScaleUtil.createImage_5($image, $image.getWidth_0(), $image.getHeight_0(), self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        }
        }
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            self.jf_animationFactoryImageScaleUtil.processAdjust_1(self);
            return JR.c('org::allbinary::animation::image::AdjustedImageArrayRotationAnimation').new.jinit_AdjustedImageArrayRotationAnimation_6($scaledImageArray, JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.i16(self.getAngleIncrement_0())), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::ImageArrayRotationAnimation').new.jinit_ImageArrayRotationAnimation_4($scaledImageArray, JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.i16(self.getAngleIncrement_0())), JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    method setImageArray_1($imageArray is copy) {
        $!jf_imageArray = $imageArray;
    }
    method getAngleIncrement_0() {
        return $!jf_angleIncrement;
    }
}


JR.register('org::allbinary::animation::image::AllBinaryArrayImageRotationAnimationFactory', org::allbinary::animation::image::AllBinaryArrayImageRotationAnimationFactory);


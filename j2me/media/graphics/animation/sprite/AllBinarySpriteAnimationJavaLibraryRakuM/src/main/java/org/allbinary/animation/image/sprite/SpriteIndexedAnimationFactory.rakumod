# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
my $jci_SpriteIndexedAnimationFactory;

class org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {
    has $.jf_animationFactorySpriteScaleUtil is rw = Any;
    has $.jf_basicColorArray is rw = Any;

    submethod TWEAK() { $jci_SpriteIndexedAnimationFactory or org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_SpriteIndexedAnimationFactory;
        $jci_SpriteIndexedAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_SpriteIndexedAnimationFactory() {
        $!jf_animationFactorySpriteScaleUtil = JR.c('org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil').getInstance_0();
        $!jf_basicColorArray = JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ZERO_ARRAY;
        self;
    }
    method createCWHDXY_7($image is copy, $basicColorArray is copy, $width is copy, $height is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        $jci_SpriteIndexedAnimationFactory or org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory.jclinit;
        return JR.c('org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory').new.jinit_SpriteIndexedAnimationFactory_8($image, $basicColorArray, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $width, $height, $dx, $dy, $animationBehaviorFactory);
    }
    method createCWH_5($image is copy, $basicColorArray is copy, $width is copy, $height is copy, $animationBehaviorFactory is copy) {
        $jci_SpriteIndexedAnimationFactory or org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory.jclinit;
        my $spriteIndexedAnimationFactory = JR.c('org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory').new.jinit_SpriteIndexedAnimationFactory_8($image, $basicColorArray, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory);
        $spriteIndexedAnimationFactory.initHWH_0();
        return $spriteIndexedAnimationFactory;
    }
    method createWH_4($image is copy, $width is copy, $height is copy, $animationBehaviorFactory is copy) {
        $jci_SpriteIndexedAnimationFactory or org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory.jclinit;
        return JR.c('org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory').new.jinit_SpriteIndexedAnimationFactory_8($image, JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ZERO_ARRAY, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory);
    }
    method jinit_SpriteIndexedAnimationFactory_8($image is copy, $basicColorArray is copy, $sequenceArray is copy, $width is copy, $height is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, $sequenceArray, $width, $height, $dx, $dy, $animationBehaviorFactory);
        self.initFields_SpriteIndexedAnimationFactory();
        $!jf_basicColorArray = $basicColorArray;
        self;
    }
    method initHWH_0() {
        self.jf_animationFactoryInitializationVisitor.jf_dx = JR.i32(-(JR.shr(self.jf_animationFactoryInitializationVisitor.jf_width, 2)));
        self.jf_animationFactoryInitializationVisitor.jf_dy = JR.i32(-(JR.shr(self.jf_animationFactoryInitializationVisitor.jf_height, 2)));
        if (JR.c('org::allbinary::AndroidUtil').isAndroid_0()) {
            self.jf_animationFactoryInitializationVisitor.jf_dx = JR.i32(self.jf_animationFactoryInitializationVisitor.jf_dx + 3);
        }
    }
    method getInstance_1($instanceId is copy) {
        my $sprite = $!jf_animationFactorySpriteScaleUtil.createImage_5(self.getImage_0(), self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            return JR.c('org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation').new.jinit_AdjustedSpriteIndexedAnimation_6($sprite, self.getImage_0(), $!jf_basicColorArray, self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::sprite::SpriteIndexedAnimation').new.jinit_SpriteIndexedAnimation_4($sprite, self.getImage_0(), $!jf_basicColorArray, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    method getInstanceAnimation_1($animationInterface is copy) {
        return self.getInstance_1(0);
    }
}


JR.register('org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory', org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory);


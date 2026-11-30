# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_OneRowSpriteIndexedAnimationFactory;

class org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory {
    has $.jf_animationFactorySpriteScaleUtil is rw = Any;

    submethod TWEAK() { $jci_OneRowSpriteIndexedAnimationFactory or org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_OneRowSpriteIndexedAnimationFactory;
        $jci_OneRowSpriteIndexedAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_OneRowSpriteIndexedAnimationFactory() {
        $!jf_animationFactorySpriteScaleUtil = JR.c('org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil').getInstance_0();
        self;
    }
    method createFactoryDX_3($image is copy, $dx is copy, $animationBehaviorFactory is copy) {
        $jci_OneRowSpriteIndexedAnimationFactory or org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory.jclinit;
        my $oneRowSpriteIndexedAnimationFactory = JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').new.jinit_OneRowSpriteIndexedAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $image.getHeight_0(), $image.getHeight_0(), 0, 0, $animationBehaviorFactory);
        $oneRowSpriteIndexedAnimationFactory.initW_1($dx);
        return $oneRowSpriteIndexedAnimationFactory;
    }
    method createFactoryDXY_4($image is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        $jci_OneRowSpriteIndexedAnimationFactory or org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory.jclinit;
        my $oneRowSpriteIndexedAnimationFactory = JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').new.jinit_OneRowSpriteIndexedAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $image.getHeight_0(), $image.getHeight_0(), 0, 0, $animationBehaviorFactory);
        $oneRowSpriteIndexedAnimationFactory.init_2($dx, $dy);
        return $oneRowSpriteIndexedAnimationFactory;
    }
    method createFactoryWH_4($image is copy, $width is copy, $height is copy, $animationBehaviorFactory is copy) {
        $jci_OneRowSpriteIndexedAnimationFactory or org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory.jclinit;
        return JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').new.jinit_OneRowSpriteIndexedAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory);
    }
    method createFactory_2($image is copy, $animationBehaviorFactory is copy) {
        $jci_OneRowSpriteIndexedAnimationFactory or org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory.jclinit;
        return JR.c('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory').new.jinit_OneRowSpriteIndexedAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $image.getHeight_0(), $image.getHeight_0(), 0, 0, $animationBehaviorFactory);
    }
    method jinit_OneRowSpriteIndexedAnimationFactory_7($image is copy, $sequenceArray is copy, $width is copy, $height is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, $sequenceArray, $width, $height, $dx, $dy, $animationBehaviorFactory);
        self.initFields_OneRowSpriteIndexedAnimationFactory();
        self;
    }
    method init_2($dx is copy, $dy is copy) {
        self.jf_animationFactoryInitializationVisitor.jf_dx = $dx;
        self.jf_animationFactoryInitializationVisitor.jf_dy = $dy;
    }
    method initW_1($dx is copy) {
        self.init_2($dx, 0);
        self.jf_animationFactoryInitializationVisitor.jf_dx = JR.i32(self.jf_animationFactoryInitializationVisitor.jf_dx + JR.i32(-(JR.shr(self.jf_animationFactoryInitializationVisitor.jf_width, 2))));
    }
    method getInstance_1($instanceId is copy) {
        my $sprite = $!jf_animationFactorySpriteScaleUtil.createImage_5(self.getImage_0(), self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            return JR.c('org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation').new.jinit_AdjustedSpriteIndexedAnimation_6($sprite, self.getImage_0(), JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ZERO_ARRAY, self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::sprite::SpriteIndexedAnimation').new.jinit_SpriteIndexedAnimation_4($sprite, self.getImage_0(), JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ZERO_ARRAY, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
}


JR.register('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory', org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory);


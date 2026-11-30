# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
my $jci_ColorCompositeSpriteIndexedAnimationFactory;

class org::allbinary::animation::image::sprite::ColorCompositeSpriteIndexedAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {
    has $.jf_animationFactorySpriteScaleUtil is rw = Any;
    has $.jf_basicColorArray is rw = Any;

    submethod TWEAK() { $jci_ColorCompositeSpriteIndexedAnimationFactory or org::allbinary::animation::image::sprite::ColorCompositeSpriteIndexedAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_ColorCompositeSpriteIndexedAnimationFactory;
        $jci_ColorCompositeSpriteIndexedAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_ColorCompositeSpriteIndexedAnimationFactory() {
        $!jf_animationFactorySpriteScaleUtil = JR.c('org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil').getInstance_0();
        self;
    }
    method jinit_ColorCompositeSpriteIndexedAnimationFactory_5($image is copy, $basicColorArray is copy, $width is copy, $height is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $width, $height, 0, 0, $animationBehaviorFactory);
        self.initFields_ColorCompositeSpriteIndexedAnimationFactory();
        $!jf_basicColorArray = $basicColorArray;
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $sprite = $!jf_animationFactorySpriteScaleUtil.createImage_5(self.getImage_0(), self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        return JR.c('org::allbinary::animation::image::sprite::SpriteIndexedAnimation').new.jinit_SpriteIndexedAnimation_4($sprite, self.getImage_0(), $!jf_basicColorArray, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
    method getInstanceAnimation_1($animationInterface is copy) {
        return self.getInstance_1(0);
    }
}


JR.register('org::allbinary::animation::image::sprite::ColorCompositeSpriteIndexedAnimationFactory', org::allbinary::animation::image::sprite::ColorCompositeSpriteIndexedAnimationFactory);


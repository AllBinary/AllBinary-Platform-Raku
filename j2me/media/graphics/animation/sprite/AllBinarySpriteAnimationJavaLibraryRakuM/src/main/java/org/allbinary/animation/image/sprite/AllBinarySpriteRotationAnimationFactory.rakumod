# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
need org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface;
my $jci_AllBinarySpriteRotationAnimationFactory;

class org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory is org::allbinary::animation::image::BaseImageAnimationFactory does org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface {
    has $.jf_animationFactorySpriteScaleUtil is rw = Any;

    submethod TWEAK() { $jci_AllBinarySpriteRotationAnimationFactory or org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_AllBinarySpriteRotationAnimationFactory;
        $jci_AllBinarySpriteRotationAnimationFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_AllBinarySpriteRotationAnimationFactory() {
        $!jf_animationFactorySpriteScaleUtil = JR.c('org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil').getInstance_0();
        self;
    }
    method createWHDY_4($image is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        $jci_AllBinarySpriteRotationAnimationFactory or org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory.jclinit;
        my $spriteRotationAnimationFactory = JR.c('org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory').new.jinit_AllBinarySpriteRotationAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), (JR.shr($image.getHeight_0(), 2)), (JR.shr($image.getHeight_0(), 2)), 0, 0, $animationBehaviorFactory);
        $spriteRotationAnimationFactory.initWH_2($dx, $dy);
        return $spriteRotationAnimationFactory;
    }
    method createWH_2($image is copy, $animationBehaviorFactory is copy) {
        $jci_AllBinarySpriteRotationAnimationFactory or org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory.jclinit;
        return JR.c('org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory').createWHDY_4($image, 0, 0, $animationBehaviorFactory);
    }
    method createDXY_4($image is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        $jci_AllBinarySpriteRotationAnimationFactory or org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory.jclinit;
        my $spriteRotationAnimationFactory = JR.c('org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory').new.jinit_AllBinarySpriteRotationAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $image.getHeight_0(), $image.getHeight_0(), 0, 0, $animationBehaviorFactory);
        $spriteRotationAnimationFactory.init_2($dx, $dy);
        return $spriteRotationAnimationFactory;
    }
    method createDXYQ_4($image is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        $jci_AllBinarySpriteRotationAnimationFactory or org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory.jclinit;
        my $spriteRotationAnimationFactory = JR.c('org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory').new.jinit_AllBinarySpriteRotationAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), (JR.shr($image.getHeight_0(), 2)), (JR.shr($image.getHeight_0(), 2)), 0, 0, $animationBehaviorFactory);
        $spriteRotationAnimationFactory.init_2($dx, $dy);
        return $spriteRotationAnimationFactory;
    }
    method createQ_2($image is copy, $animationBehaviorFactory is copy) {
        $jci_AllBinarySpriteRotationAnimationFactory or org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory.jclinit;
        return JR.c('org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory').new.jinit_AllBinarySpriteRotationAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), (JR.shr($image.getHeight_0(), 2)), (JR.shr($image.getHeight_0(), 2)), 0, 0, $animationBehaviorFactory);
    }
    method createWHF_2($image is copy, $animationBehaviorFactory is copy) {
        $jci_AllBinarySpriteRotationAnimationFactory or org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory.jclinit;
        return JR.c('org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory').new.jinit_AllBinarySpriteRotationAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $image.getHeight_0(), $image.getHeight_0(), 0, 0, $animationBehaviorFactory);
    }
    method jinit_AllBinarySpriteRotationAnimationFactory_7($image is copy, $sequenceArray is copy, $width is copy, $height is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, $sequenceArray, $width, $height, $dx, $dy, $animationBehaviorFactory);
        self.initFields_AllBinarySpriteRotationAnimationFactory();
        if ((JR.same($animationBehaviorFactory, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()))) {
            JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', self);
        }
        self;
    }
    method init_2($dx is copy, $dy is copy) {
        self.jf_animationFactoryInitializationVisitor.jf_dx = $dx;
        self.jf_animationFactoryInitializationVisitor.jf_dy = $dy;
    }
    method initWH_2($dx is copy, $dy is copy) {
        self.init_2($dx, $dy);
        self.jf_animationFactoryInitializationVisitor.jf_dx = JR.i32(self.jf_animationFactoryInitializationVisitor.jf_dx + JR.idiv(JR.i32(-self.jf_animationFactoryInitializationVisitor.jf_width), 5));
        self.jf_animationFactoryInitializationVisitor.jf_dy = JR.i32(self.jf_animationFactoryInitializationVisitor.jf_dy + JR.idiv(JR.i32(-self.jf_animationFactoryInitializationVisitor.jf_height), 5));
    }
    method getInstance_1($instanceId is copy) {
        my $sprite = $!jf_animationFactorySpriteScaleUtil.createImage_5(self.getImage_0(), self.jf_animationFactoryInitializationVisitor.jf_width, self.jf_animationFactoryInitializationVisitor.jf_height, self.jf_scaleProperties.jf_scaleWidth, self.jf_scaleProperties.jf_scaleHeight);
        if (((self.jf_animationFactoryInitializationVisitor.jf_dx != 0) || (self.jf_animationFactoryInitializationVisitor.jf_dy != 0))) {
            return JR.c('org::allbinary::animation::image::sprite::AllBinaryAdjustedSpriteRotationAnimation').new.jinit_AllBinaryAdjustedSpriteRotationAnimation_5($sprite, self.getImage_0(), self.jf_animationFactoryInitializationVisitor.jf_dx, self.jf_animationFactoryInitializationVisitor.jf_dy, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimation').new.jinit_AllBinarySpriteRotationAnimation_3($sprite, self.getImage_0(), self.jf_animationBehaviorFactory.getOrCreateInstance_0());
        }
    }
    method getInstanceAnimation_1($animationInterface is copy) {
        return self.getInstance_1(0);
    }
}


JR.register('org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory', org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory);


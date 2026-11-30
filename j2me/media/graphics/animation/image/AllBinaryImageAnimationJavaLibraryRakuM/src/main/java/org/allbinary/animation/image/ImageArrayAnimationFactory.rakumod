# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_ImageArrayAnimationFactory;

class org::allbinary::animation::image::ImageArrayAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;
    has $.jf_imageArray is rw = Any;
    has $.jf_animationBehaviorFactory is rw = Any;

    submethod TWEAK() { $jci_ImageArrayAnimationFactory or org::allbinary::animation::image::ImageArrayAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_ImageArrayAnimationFactory;
        $jci_ImageArrayAnimationFactory = True;
    }

    method initFields_ImageArrayAnimationFactory() {
        $!jf_dx = 0;
        $!jf_dy = 0;
        self;
    }
    method jinit_ImageArrayAnimationFactory_4($imageArray is copy, $dx is copy, $dy is copy, $animationBehaviorFactory is copy) {
        self.jinit_Object_0();
        self.initFields_ImageArrayAnimationFactory();
        $!jf_imageArray = $imageArray;
        $!jf_animationBehaviorFactory = $animationBehaviorFactory;
        $!jf_dx = $dx;
        $!jf_dy = $dy;
        self;
    }
    method getInstance_1($instanceId is copy) {
        if ((($!jf_dx != 0) || ($!jf_dy != 0))) {
            return JR.c('org::allbinary::animation::image::AdjustedImageArrayAnimation').new.jinit_AdjustedImageArrayAnimation_4($!jf_imageArray, $!jf_dx, $!jf_dy, $!jf_animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            return JR.c('org::allbinary::animation::image::ImageArrayAnimation').new.jinit_ImageArrayAnimation_2($!jf_imageArray, JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0());
        }
    }
    method setInitialScale_1($scaleProperties is copy) {
    }
}


JR.register('org::allbinary::animation::image::ImageArrayAnimationFactory', org::allbinary::animation::image::ImageArrayAnimationFactory);


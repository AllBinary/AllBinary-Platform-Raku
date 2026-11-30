# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::AdjustedImageArrayRotationAnimation;
need org::allbinary::logic::util::cache::CacheableInterface;
my $jci_ImageArrayRotationAnimationCacheable;

class org::allbinary::animation::image::ImageArrayRotationAnimationCacheable is org::allbinary::animation::image::AdjustedImageArrayRotationAnimation does org::allbinary::logic::util::cache::CacheableInterface {

    submethod TWEAK() { $jci_ImageArrayRotationAnimationCacheable or org::allbinary::animation::image::ImageArrayRotationAnimationCacheable.jclinit; }

    method jclinit() {
        return if $jci_ImageArrayRotationAnimationCacheable;
        $jci_ImageArrayRotationAnimationCacheable = True;
        org::allbinary::animation::image::AdjustedImageArrayRotationAnimation.jclinit;
    }

    method initFields_ImageArrayRotationAnimationCacheable() {
        self;
    }
    method jinit_ImageArrayRotationAnimationCacheable_2($anyType is copy, $animationBehavior is copy) {
        self.jinit_AdjustedImageArrayRotationAnimation_6(($anyType).getImageArray_0(), ($anyType).getAngleInfoP_0(), ($anyType).getTotalAngle_0(), ($anyType).getDx_0(), ($anyType).getDy_0(), $animationBehavior);
        self.initFields_ImageArrayRotationAnimationCacheable();
        self;
    }
    method getKey_0() {
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
}


JR.register('org::allbinary::animation::image::ImageArrayRotationAnimationCacheable', org::allbinary::animation::image::ImageArrayRotationAnimationCacheable);


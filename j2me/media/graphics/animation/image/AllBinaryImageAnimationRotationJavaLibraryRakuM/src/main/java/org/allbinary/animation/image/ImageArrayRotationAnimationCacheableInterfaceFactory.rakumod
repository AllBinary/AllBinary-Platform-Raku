# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface;
my $jci_ImageArrayRotationAnimationCacheableInterfaceFactory;

class org::allbinary::animation::image::ImageArrayRotationAnimationCacheableInterfaceFactory is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface {

    submethod TWEAK() { $jci_ImageArrayRotationAnimationCacheableInterfaceFactory or org::allbinary::animation::image::ImageArrayRotationAnimationCacheableInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_ImageArrayRotationAnimationCacheableInterfaceFactory;
        $jci_ImageArrayRotationAnimationCacheableInterfaceFactory = True;
    }

    method initFields_ImageArrayRotationAnimationCacheableInterfaceFactory() {
        self;
    }

    method jinit_ImageArrayRotationAnimationCacheableInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_ImageArrayRotationAnimationCacheableInterfaceFactory();
        self;
    }
    method getInstance_1($key is copy) {
        return JR.c('org::allbinary::animation::image::ImageArrayRotationAnimationCacheable').new.jinit_ImageArrayRotationAnimationCacheable_2($key, JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0());
    }
}


JR.register('org::allbinary::animation::image::ImageArrayRotationAnimationCacheableInterfaceFactory', org::allbinary::animation::image::ImageArrayRotationAnimationCacheableInterfaceFactory);


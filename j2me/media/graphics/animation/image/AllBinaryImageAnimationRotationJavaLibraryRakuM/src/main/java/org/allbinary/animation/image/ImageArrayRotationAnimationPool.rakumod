# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::BasicArrayListResetablePool;
my $jci_ImageArrayRotationAnimationPool;
my $jsf_ImageArrayRotationAnimationPool__IMAGE_ROTATION_ANIMATION_POOL = Any;

class org::allbinary::animation::image::ImageArrayRotationAnimationPool is org::allbinary::logic::util::cache::BasicArrayListResetablePool {

    submethod TWEAK() { $jci_ImageArrayRotationAnimationPool or org::allbinary::animation::image::ImageArrayRotationAnimationPool.jclinit; }

    method jclinit() {
        return if $jci_ImageArrayRotationAnimationPool;
        $jci_ImageArrayRotationAnimationPool = True;
        org::allbinary::logic::util::cache::BasicArrayListResetablePool.jclinit;
        $jsf_ImageArrayRotationAnimationPool__IMAGE_ROTATION_ANIMATION_POOL = JR.c('org::allbinary::animation::image::ImageArrayRotationAnimationPool').new.jinit_ImageArrayRotationAnimationPool_1(JR.c('org::allbinary::animation::image::ImageArrayRotationAnimationCacheableInterfaceFactory').new.jinit_ImageArrayRotationAnimationCacheableInterfaceFactory_0());
    }
    method jsget_IMAGE_ROTATION_ANIMATION_POOL() is rw { $jci_ImageArrayRotationAnimationPool or org::allbinary::animation::image::ImageArrayRotationAnimationPool.jclinit; $jsf_ImageArrayRotationAnimationPool__IMAGE_ROTATION_ANIMATION_POOL }

    method initFields_ImageArrayRotationAnimationPool() {
        self;
    }
    method jinit_ImageArrayRotationAnimationPool_1($cacheableInterfaceFactoryInterface is copy) {
        self.jinit_BasicArrayListResetablePool_1($cacheableInterfaceFactoryInterface);
        self.initFields_ImageArrayRotationAnimationPool();
        self;
    }
    method getInstance_0() {
        $jci_ImageArrayRotationAnimationPool or org::allbinary::animation::image::ImageArrayRotationAnimationPool.jclinit;
        return $jsf_ImageArrayRotationAnimationPool__IMAGE_ROTATION_ANIMATION_POOL;
    }
    method remove_1($key is copy) {
        my $cacheableInterface = self.org::allbinary::logic::util::cache::BasicArrayListResetablePool::remove_1($key);
        my $allBinaryImageRotationAnimationInfo = $key;
        my $imageArrayRotationAnimationCacheable = ($cacheableInterface);
        $imageArrayRotationAnimationCacheable.setImageArray_1($allBinaryImageRotationAnimationInfo.getImageArray_0());
        return $cacheableInterface;
    }
}


JR.register('org::allbinary::animation::image::ImageArrayRotationAnimationPool', org::allbinary::animation::image::ImageArrayRotationAnimationPool);


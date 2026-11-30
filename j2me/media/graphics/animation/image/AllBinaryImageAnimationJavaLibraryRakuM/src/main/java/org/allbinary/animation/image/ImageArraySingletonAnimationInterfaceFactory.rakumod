# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::SingletonAnimationInterfaceFactory;
my $jci_ImageArraySingletonAnimationInterfaceFactory;

class org::allbinary::animation::image::ImageArraySingletonAnimationInterfaceFactory is org::allbinary::animation::SingletonAnimationInterfaceFactory {

    submethod TWEAK() { $jci_ImageArraySingletonAnimationInterfaceFactory or org::allbinary::animation::image::ImageArraySingletonAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_ImageArraySingletonAnimationInterfaceFactory;
        $jci_ImageArraySingletonAnimationInterfaceFactory = True;
        org::allbinary::animation::SingletonAnimationInterfaceFactory.jclinit;
    }

    method initFields_ImageArraySingletonAnimationInterfaceFactory() {
        self;
    }
    method jinit_ImageArraySingletonAnimationInterfaceFactory_1($imageArray is copy) {
        self.jinit_SingletonAnimationInterfaceFactory_1(JR.c('org::allbinary::animation::image::ImageArrayAnimation').new.jinit_ImageArrayAnimation_2($imageArray, JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0()));
        self.initFields_ImageArraySingletonAnimationInterfaceFactory();
        self;
    }
}


JR.register('org::allbinary::animation::image::ImageArraySingletonAnimationInterfaceFactory', org::allbinary::animation::image::ImageArraySingletonAnimationInterfaceFactory);


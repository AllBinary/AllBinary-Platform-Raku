# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::SingletonAnimationInterfaceFactory;
my $jci_ImageAnimationSingletonInterfaceFactory;

class org::allbinary::animation::image::ImageAnimationSingletonInterfaceFactory is org::allbinary::animation::SingletonAnimationInterfaceFactory {

    submethod TWEAK() { $jci_ImageAnimationSingletonInterfaceFactory or org::allbinary::animation::image::ImageAnimationSingletonInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_ImageAnimationSingletonInterfaceFactory;
        $jci_ImageAnimationSingletonInterfaceFactory = True;
        org::allbinary::animation::SingletonAnimationInterfaceFactory.jclinit;
    }

    method initFields_ImageAnimationSingletonInterfaceFactory() {
        self;
    }
    method jinit_ImageAnimationSingletonInterfaceFactory_3($animationInterface is copy, $width is copy, $height is copy) {
        self.jinit_SingletonAnimationInterfaceFactory_1(JR.c('org::allbinary::animation::image::ImageAnimation').new.jinit_ImageAnimation_2(JR.c('org::allbinary::image::AnimationFrameToImageUtil').getInstance_0().getInstanceWH_3($width, $height, $animationInterface), JR.c('org::allbinary::animation::AnimationBehavior').getInstance_0()));
        self.initFields_ImageAnimationSingletonInterfaceFactory();
        self;
    }
}


JR.register('org::allbinary::animation::image::ImageAnimationSingletonInterfaceFactory', org::allbinary::animation::image::ImageAnimationSingletonInterfaceFactory);


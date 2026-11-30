# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory;
my $jci_AllBinaryPlatformImageRotationAnimationFactory;

class org::allbinary::animation::image::AllBinaryPlatformImageRotationAnimationFactory is org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory {

    submethod TWEAK() { $jci_AllBinaryPlatformImageRotationAnimationFactory or org::allbinary::animation::image::AllBinaryPlatformImageRotationAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryPlatformImageRotationAnimationFactory;
        $jci_AllBinaryPlatformImageRotationAnimationFactory = True;
        org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory.jclinit;
    }

    method initFields_AllBinaryPlatformImageRotationAnimationFactory() {
        self;
    }
    method jinit_AllBinaryPlatformImageRotationAnimationFactory_6($image is copy, $width is copy, $height is copy, $angleIncrement is copy, $animationBehaviorFactory is copy, $resizeCanvasForRotation is copy) {
        self.jinit_AllBinaryAndroidImageRotationAnimationFactory_6($image, $width, $height, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation);
        self.initFields_AllBinaryPlatformImageRotationAnimationFactory();
        self;
    }
}


JR.register('org::allbinary::animation::image::AllBinaryPlatformImageRotationAnimationFactory', org::allbinary::animation::image::AllBinaryPlatformImageRotationAnimationFactory);


# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::BaseImageAnimationFactory;
my $jci_AllBinaryScreenRelationalImageAnimationInterfaceFactory;

class org::allbinary::animation::image::AllBinaryScreenRelationalImageAnimationInterfaceFactory is org::allbinary::animation::image::BaseImageAnimationFactory {
    has $.jf_lastImage is rw = Any;

    submethod TWEAK() { $jci_AllBinaryScreenRelationalImageAnimationInterfaceFactory or org::allbinary::animation::image::AllBinaryScreenRelationalImageAnimationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryScreenRelationalImageAnimationInterfaceFactory;
        $jci_AllBinaryScreenRelationalImageAnimationInterfaceFactory = True;
        org::allbinary::animation::image::BaseImageAnimationFactory.jclinit;
    }

    method initFields_AllBinaryScreenRelationalImageAnimationInterfaceFactory() {
        $!jf_lastImage = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
        self;
    }
    method jinit_AllBinaryScreenRelationalImageAnimationInterfaceFactory_2($image is copy, $animationBehaviorFactory is copy) {
        self.jinit_BaseImageAnimationFactory_7($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), 0, 0, 0, 0, $animationBehaviorFactory);
        self.initFields_AllBinaryScreenRelationalImageAnimationInterfaceFactory();
        if ((!JR.same($!jf_lastImage, JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
            my $androidImageInterface = $!jf_lastImage;
            $androidImageInterface.getBitmap_0().recycle_0();
        }
        my $scale = JR.c('org::allbinary::graphics::displayable::ScreenRelationalUtil').getInstance_0().getScaleImage_1($image);
        $!jf_lastImage = JR.c('org::allbinary::media::image::ImageScaleUtil').getInstance_0().createImage_5(JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0(), self.getImage_0(), $scale, $scale, False);
        self;
    }
    method getInstance_1($instanceId is copy) {
        return JR.c('org::allbinary::animation::image::ImageAnimation').new.jinit_ImageAnimation_2($!jf_lastImage, self.jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
}


JR.register('org::allbinary::animation::image::AllBinaryScreenRelationalImageAnimationInterfaceFactory', org::allbinary::animation::image::AllBinaryScreenRelationalImageAnimationInterfaceFactory);


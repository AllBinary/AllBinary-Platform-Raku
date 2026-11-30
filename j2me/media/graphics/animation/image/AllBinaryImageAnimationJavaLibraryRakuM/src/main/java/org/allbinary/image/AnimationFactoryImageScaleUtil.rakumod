# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnimationFactoryImageScaleUtil;
my $jsf_AnimationFactoryImageScaleUtil__instance = Any;

class org::allbinary::image::AnimationFactoryImageScaleUtil is java::lang::Object {
    has $.jf_imageScaleUtil is rw = Any;

    submethod TWEAK() { $jci_AnimationFactoryImageScaleUtil or org::allbinary::image::AnimationFactoryImageScaleUtil.jclinit; }

    method jclinit() {
        return if $jci_AnimationFactoryImageScaleUtil;
        $jci_AnimationFactoryImageScaleUtil = True;
        $jsf_AnimationFactoryImageScaleUtil__instance = JR.c('org::allbinary::image::AnimationFactoryImageScaleUtil').new.jinit_AnimationFactoryImageScaleUtil_0();
    }
    method jsget_instance() is rw { $jci_AnimationFactoryImageScaleUtil or org::allbinary::image::AnimationFactoryImageScaleUtil.jclinit; $jsf_AnimationFactoryImageScaleUtil__instance }

    method initFields_AnimationFactoryImageScaleUtil() {
        $!jf_imageScaleUtil = JR.c('org::allbinary::media::image::ImageJ2MEScaleUtil').getInstance_0();
        self;
    }

    method jinit_AnimationFactoryImageScaleUtil_0() {
        self.jinit_Object_0();
        self.initFields_AnimationFactoryImageScaleUtil();
        self;
    }
    method getInstance_0() {
        $jci_AnimationFactoryImageScaleUtil or org::allbinary::image::AnimationFactoryImageScaleUtil.jclinit;
        return $jsf_AnimationFactoryImageScaleUtil__instance;
    }
    method createImage_5($image is copy, $width is copy, $height is copy, $scaleWidth is copy, $scaleHeight is copy) {
        my $scaledImage = Any;
        if ((($scaleWidth != 0) && ($scaleHeight != 0))) {
            my $scaleX = JR.f32(JR.ddiv((JR.f32($scaleWidth)), (JR.f32($width))));
            my $scaleY = JR.f32(JR.ddiv((JR.f32($scaleHeight)), (JR.f32($height))));
            if ((((($scaleX == JR.f32(1.0e0)) && ($scaleY == JR.f32(1.0e0)))) || ((($scaleX == JR.f32(0.0e0)) || ($scaleY == JR.f32(0.0e0)))))) {
                $scaledImage = $image;
            } else {
                my $scaledWidth = JR.d2i((JR.f32($scaleX * JR.f32($width))));
                my $scaledHeight = JR.d2i((JR.f32($scaleY * JR.f32($height))));
                $scaledImage = $!jf_imageScaleUtil.scale_3($image, $scaledWidth, $scaledHeight);
            }
        } else {
            $scaledImage = $image;
        }
        return $scaledImage;
    }
    method processAdjust_1($baseImageAnimationFactory is copy) {
        my $scaleProperties = $baseImageAnimationFactory.getScalePropertiesP_0();
        if ((($scaleProperties.jf_scaleWidth != 0) && ($scaleProperties.jf_scaleHeight != 0))) {
            my $animationFactoryInitializationVisitor = $baseImageAnimationFactory.getAnimationFactoryInitializationVisitorP_0();
            my $scaleX = JR.f32(JR.ddiv((JR.f32($scaleProperties.jf_scaleWidth)), (JR.f32($animationFactoryInitializationVisitor.jf_width))));
            my $scaleY = JR.f32(JR.ddiv((JR.f32($scaleProperties.jf_scaleHeight)), (JR.f32($animationFactoryInitializationVisitor.jf_height))));
            if ((((($scaleX == JR.f32(1.0e0)) && ($scaleY == JR.f32(1.0e0)))) || ((($scaleX == JR.f32(0.0e0)) || ($scaleY == JR.f32(0.0e0)))))) {
            } else {
                $animationFactoryInitializationVisitor.jf_dx = JR.d2i((JR.f32(JR.f32($animationFactoryInitializationVisitor.jf_originalDx) * $scaleX)));
                $animationFactoryInitializationVisitor.jf_dy = JR.d2i((JR.f32(JR.f32($animationFactoryInitializationVisitor.jf_originalDy) * $scaleY)));
            }
        } else {
        }
    }
}


JR.register('org::allbinary::image::AnimationFactoryImageScaleUtil', org::allbinary::image::AnimationFactoryImageScaleUtil);


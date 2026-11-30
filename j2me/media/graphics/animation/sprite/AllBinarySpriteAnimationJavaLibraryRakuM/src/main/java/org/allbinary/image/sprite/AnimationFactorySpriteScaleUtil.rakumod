# Generated Code Do Not Modify
# package org.allbinary.image.sprite
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnimationFactorySpriteScaleUtil;
my $jsf_AnimationFactorySpriteScaleUtil__instance = Any;

class org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil is java::lang::Object {
    has $.jf_imageCache is rw = Any;
    has $.jf_imageScaleUtil is rw = Any;
    has $.jf_openGLUtil is rw = Any;
    has $.jf_j2seMath is rw = Any;
    has $.jf_openGLESImageExclusionUtil is rw = Any;

    submethod TWEAK() { $jci_AnimationFactorySpriteScaleUtil or org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil.jclinit; }

    method jclinit() {
        return if $jci_AnimationFactorySpriteScaleUtil;
        $jci_AnimationFactorySpriteScaleUtil = True;
        $jsf_AnimationFactorySpriteScaleUtil__instance = JR.c('org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil').new.jinit_AnimationFactorySpriteScaleUtil_0();
    }
    method jsget_instance() is rw { $jci_AnimationFactorySpriteScaleUtil or org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil.jclinit; $jsf_AnimationFactorySpriteScaleUtil__instance }

    method initFields_AnimationFactorySpriteScaleUtil() {
        $!jf_imageCache = JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0();
        $!jf_imageScaleUtil = JR.c('org::allbinary::media::image::ImageScaleUtil').getInstance_0();
        $!jf_openGLUtil = JR.c('org::allbinary::graphics::opengles::OpenGLUtil').getInstance_0();
        $!jf_j2seMath = JR.c('org::allbinary::logic::math::J2SEMath').getInstance_0();
        $!jf_openGLESImageExclusionUtil = JR.c('org::allbinary::image::opengles::OpenGLESImageExclusionUtil').getInstance_0();
        self;
    }

    method jinit_AnimationFactorySpriteScaleUtil_0() {
        self.jinit_Object_0();
        self.initFields_AnimationFactorySpriteScaleUtil();
        self;
    }
    method getInstance_0() {
        $jci_AnimationFactorySpriteScaleUtil or org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil.jclinit;
        return $jsf_AnimationFactorySpriteScaleUtil__instance;
    }
    method createImage_5($image is copy, $width is copy, $height is copy, $scaleWidth is copy, $scaleHeight is copy) {
        my $spriteFactory = JR.c('org::allbinary::game::layer::SpriteFactory').getInstance_0();
        my $sprite = Any;
        my $scaledImage = Any;
        if ((($scaleWidth != 0) && ($scaleHeight != 0))) {
            my $scaleX = JR.f32(JR.ddiv((JR.f32($scaleWidth)), (JR.f32($width))));
            my $scaleY = JR.f32(JR.ddiv((JR.f32($scaleHeight)), (JR.f32($height))));
            if ((((($scaleX == JR.f32(1.0e0)) && ($scaleY == JR.f32(1.0e0)))) || ((($scaleX == JR.f32(0.0e0)) || ($scaleY == JR.f32(0.0e0)))))) {
                $scaledImage = $!jf_openGLUtil.addImage_1($image);
                $sprite = $spriteFactory.createSprite_3($scaledImage, $width, $height);
            } else {
                if ($!jf_openGLESImageExclusionUtil.isCustomScaling_1($image)) {
                    my $width2 = $!jf_j2seMath.round_1(JR.f32(JR.f32(($scaleWidth)) - JR.f32(0.5e0)));
                    my $height2 = $!jf_j2seMath.round_1(JR.f32(JR.f32(($scaleHeight)) - JR.f32(0.5e0)));
                    my $multiplesOf16Width = JR.idiv($width2, 16);
                    my $by16Width = JR.i32($multiplesOf16Width * 16);
                    $scaleX = JR.f32(JR.ddiv((JR.f32($by16Width)), JR.f32($width)));
                    my $multiplesOf16Height = JR.idiv($height2, 16);
                    my $by16Height = JR.i32($multiplesOf16Height * 16);
                    $scaleY = JR.f32(JR.ddiv((JR.f32($by16Height)), JR.f32($height)));
                    if (($scaleWidth < $width)) {
                        $scaleX = JR.f32($scaleX * JR.f32(2.35e0));
                    }
                    if (($scaleHeight < $height)) {
                        $scaleY = JR.f32($scaleY * JR.f32(2.35e0));
                    }
                }
                $scaledImage = $!jf_imageScaleUtil.createImage2_7($!jf_imageCache, $image, $scaleX, JR.f32(1.0e0), $scaleY, JR.f32(1.0e0), True);
                $sprite = $spriteFactory.createSprite_3($scaledImage, JR.d2i((JR.f32(JR.f32($width) * $scaleX))), JR.d2i((JR.f32(JR.f32($height) * $scaleY))));
            }
        } else {
            $scaledImage = $!jf_openGLUtil.addImage_1($image);
            $sprite = $spriteFactory.createSprite_3($scaledImage, $width, $height);
        }
        return $sprite;
    }
}


JR.register('org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil', org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil);


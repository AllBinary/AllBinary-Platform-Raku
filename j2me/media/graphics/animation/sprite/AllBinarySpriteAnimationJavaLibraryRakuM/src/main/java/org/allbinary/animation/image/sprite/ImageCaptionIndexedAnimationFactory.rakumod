# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationInterfaceFactoryInterface;
my $jci_ImageCaptionIndexedAnimationFactory;

class org::allbinary::animation::image::sprite::ImageCaptionIndexedAnimationFactory is java::lang::Object does org::allbinary::animation::AnimationInterfaceFactoryInterface {
    has $.jf_animationFactoryImageScaleUtil is rw = Any;
    has $.jf_animationFactorySpriteScaleUtil is rw = Any;
    has $.jf_captionImage is rw = Any;
    has $.jf_spriteMovieImage is rw = Any;
    has $.jf_frameWidth is rw = 0;
    has $.jf_frameHeight is rw = 0;
    has $.jf_captionDx is rw = 0;
    has $.jf_captionDy is rw = 0;
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;
    has $.jf_time is rw = 0;
    has $.jf_soundInterface is rw = Any;
    has $.jf_scaleProperties is rw = Any;
    has $.jf_animationBehaviorFactory is rw = Any;

    submethod TWEAK() { $jci_ImageCaptionIndexedAnimationFactory or org::allbinary::animation::image::sprite::ImageCaptionIndexedAnimationFactory.jclinit; }

    method jclinit() {
        return if $jci_ImageCaptionIndexedAnimationFactory;
        $jci_ImageCaptionIndexedAnimationFactory = True;
    }

    method initFields_ImageCaptionIndexedAnimationFactory() {
        $!jf_animationFactoryImageScaleUtil = JR.c('org::allbinary::image::AnimationFactoryImageScaleUtil').getInstance_0();
        $!jf_animationFactorySpriteScaleUtil = JR.c('org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil').getInstance_0();
        $!jf_scaleProperties = JR.c('org::allbinary::media::ScaleProperties').jsget_instance;
        self;
    }
    method jinit_ImageCaptionIndexedAnimationFactory_11($captionImage is copy, $spriteMovieImage is copy, $soundInterface is copy, $frameWidth is copy, $frameHeight is copy, $captionDx is copy, $captionDy is copy, $dx is copy, $dy is copy, $time is copy, $animationBehaviorFactory is copy) {
        self.jinit_Object_0();
        self.initFields_ImageCaptionIndexedAnimationFactory();
        if ((JR.same($animationBehaviorFactory, JR.c('org::allbinary::animation::AnimationBehaviorFactory').getInstance_0()))) {
            JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2('Using default AnimationBehaviorFactory with IndexedAnimationFactory', self);
        }
        $!jf_captionImage = $captionImage;
        $!jf_spriteMovieImage = $spriteMovieImage;
        $!jf_frameWidth = $frameWidth;
        $!jf_frameHeight = $frameHeight;
        $!jf_captionDx = $captionDx;
        $!jf_captionDy = $captionDy;
        $!jf_dx = $dx;
        $!jf_dy = $dy;
        $!jf_time = $time;
        $!jf_soundInterface = $soundInterface;
        $!jf_animationBehaviorFactory = $animationBehaviorFactory;
        self;
    }
    method getInstance_1($instanceId is copy) {
        my $scaledImage = $!jf_animationFactoryImageScaleUtil.createImage_5($!jf_captionImage, $!jf_captionImage.getWidth_0(), $!jf_captionImage.getHeight_0(), $!jf_scaleProperties.jf_scaleWidth, $!jf_scaleProperties.jf_scaleHeight);
        my $animationInterface = JR.c('org::allbinary::animation::image::ImageAnimation').new.jinit_ImageAnimation_2($scaledImage, $!jf_animationBehaviorFactory.getOrCreateInstance_0());
        my $sprite = $!jf_animationFactorySpriteScaleUtil.createImage_5($!jf_spriteMovieImage, $!jf_frameWidth, $!jf_frameHeight, $!jf_scaleProperties.jf_scaleWidth, $!jf_scaleProperties.jf_scaleHeight);
        my $movieIndexedAnimationInterface = JR.c('org::allbinary::animation::image::sprite::SpriteIndexedAnimation').new.jinit_SpriteIndexedAnimation_4($sprite, $!jf_spriteMovieImage, JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ZERO_ARRAY, $!jf_animationBehaviorFactory.getOrCreateInstance_0());
        my $player = $!jf_soundInterface.getPlayerP_0();
        if ((!($player).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Sound Was not Initialized'));
        }
        return JR.c('org::allbinary::animation::caption::CaptionIndexedAnimation').new.jinit_CaptionIndexedAnimation_9($animationInterface, $movieIndexedAnimationInterface, $player, $!jf_captionDx, $!jf_captionDy, $!jf_dx, $!jf_dy, $!jf_time, $!jf_animationBehaviorFactory.getOrCreateInstance_0());
    }
    method setInitialScale_1($scaleProperties is copy) {
        $!jf_scaleProperties = $scaleProperties;
    }
}


JR.register('org::allbinary::animation::image::sprite::ImageCaptionIndexedAnimationFactory', org::allbinary::animation::image::sprite::ImageCaptionIndexedAnimationFactory);


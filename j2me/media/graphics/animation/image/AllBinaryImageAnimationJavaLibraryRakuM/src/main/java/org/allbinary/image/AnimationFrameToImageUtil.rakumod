# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnimationFrameToImageUtil;
my $jsf_AnimationFrameToImageUtil__instance = Any;

class org::allbinary::image::AnimationFrameToImageUtil is java::lang::Object {

    submethod TWEAK() { $jci_AnimationFrameToImageUtil or org::allbinary::image::AnimationFrameToImageUtil.jclinit; }

    method jclinit() {
        return if $jci_AnimationFrameToImageUtil;
        $jci_AnimationFrameToImageUtil = True;
        $jsf_AnimationFrameToImageUtil__instance = JR.c('org::allbinary::image::AnimationFrameToImageUtil').new.jinit_AnimationFrameToImageUtil_0();
    }
    method jsget_instance() is rw { $jci_AnimationFrameToImageUtil or org::allbinary::image::AnimationFrameToImageUtil.jclinit; $jsf_AnimationFrameToImageUtil__instance }

    method initFields_AnimationFrameToImageUtil() {
        self;
    }

    method jinit_AnimationFrameToImageUtil_0() {
        self.jinit_Object_0();
        self.initFields_AnimationFrameToImageUtil();
        self;
    }
    method getInstance_0() {
        $jci_AnimationFrameToImageUtil or org::allbinary::image::AnimationFrameToImageUtil.jclinit;
        return $jsf_AnimationFrameToImageUtil__instance;
    }
    method getInstanceTranslate_3($width is copy, $height is copy, $animationInterface is copy) {
        my $image = JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0().get_3(JR.getClass($jsf_AnimationFrameToImageUtil__instance).getName_0(), (JR.shr((JR.i32($width * 3)), 1)), (JR.shr((JR.i32($height * 3)), 1)));
        my $graphics = $image.getGraphics_0();
        my $tranlateX = (JR.shr($width, 2));
        my $tranlateY = (JR.shr($height, 2));
        $graphics.translate_2($tranlateX, $tranlateY);
        $animationInterface.paintXY_3($graphics, 0, 0);
        $graphics.translate_2(JR.i32(-$tranlateX), JR.i32(-$tranlateY));
        return $image;
    }
    method getInstanceWH_3($width is copy, $height is copy, $animationInterface is copy) {
        my $image = JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0().get_3(JR.getClass($jsf_AnimationFrameToImageUtil__instance).getName_0(), $width, $height);
        my $graphics = $image.getGraphics_0();
        $animationInterface.paintXY_3($graphics, 0, 0);
        return $image;
    }
}


JR.register('org::allbinary::image::AnimationFrameToImageUtil', org::allbinary::image::AnimationFrameToImageUtil);


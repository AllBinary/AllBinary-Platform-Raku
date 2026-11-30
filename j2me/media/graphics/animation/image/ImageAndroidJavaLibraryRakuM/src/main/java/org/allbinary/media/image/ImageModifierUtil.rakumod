# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageModifierUtil;

class org::allbinary::media::image::ImageModifierUtil is java::lang::Object {
    has $.jf_paint is rw = Any;

    submethod TWEAK() { $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageModifierUtil;
        $jci_ImageModifierUtil = True;
    }

    method initFields_ImageModifierUtil() {
        $!jf_paint = JR.c('android::graphics::Paint').new.jinit_Paint_1(JR.c('android::graphics::Paint').jsget_ANTI_ALIAS_FLAG);
        self;
    }

    method jinit_ImageModifierUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageModifierUtil();
        self;
    }
    method getInstanceOrCreate_0() {
        $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit;
        return JR.c('org::allbinary::media::image::ImageModifierUtil').new.jinit_ImageModifierUtil_0();
    }
    method setColor_4($unusedOriginalImage is copy, $image is copy, $imageIndex is copy, $basicColor is copy) {
        $!jf_paint.setColorFilter_1(JR.c('android::graphics::PorterDuffColorFilter').new.jinit_PorterDuffColorFilter_2($basicColor.intValue_0(), JR.c('android::graphics::PorterDuff').jsget_Mode.jf_SRC_IN));
    }
    method changeColor_4($unusedOriginalImage is copy, $image is copy, $imageIndex is copy, $basicColor is copy) {
        $!jf_paint.setColorFilter_1(JR.c('android::graphics::PorterDuffColorFilter').new.jinit_PorterDuffColorFilter_2($basicColor.intValue_0(), JR.c('android::graphics::PorterDuff').jsget_Mode.jf_SRC_IN));
    }
    method setAlpha_4($originalImage is copy, $image is copy, $imageIndex is copy, $alphaInt is copy) {
        if (($alphaInt != $!jf_paint.getAlpha_0())) {
            $!jf_paint.setAlpha_1($alphaInt);
        }
    }
    method getImageArray_1($originalImageArray is copy) {
        return $originalImageArray;
    }
    method handleImage_3($imageArray is copy, $index is copy, $image is copy) {
    }
    method reset_0() {
    }
}


JR.register('org::allbinary::media::image::ImageModifierUtil', org::allbinary::media::image::ImageModifierUtil);


# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageModifierUtil;
my $jsf_ImageModifierUtil__instance = Any;

class org::allbinary::media::image::ImageModifierUtil is java::lang::Object {

    submethod TWEAK() { $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageModifierUtil;
        $jci_ImageModifierUtil = True;
        $jsf_ImageModifierUtil__instance = JR.c('org::allbinary::media::image::ImageModifierUtil').new.jinit_ImageModifierUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit; $jsf_ImageModifierUtil__instance }

    method initFields_ImageModifierUtil() {
        self;
    }

    method jinit_ImageModifierUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageModifierUtil();
        self;
    }
    method getInstanceOrCreate_0() {
        $jci_ImageModifierUtil or org::allbinary::media::image::ImageModifierUtil.jclinit;
        return $jsf_ImageModifierUtil__instance;
    }
    method setColor_4($unusedOriginalImage is copy, $image is copy, $imageIndex is copy, $basicColor is copy) {
    }
    method changeColor_4($unusedOriginalImage is copy, $image is copy, $imageIndex is copy, $basicColor is copy) {
    }
    method setAlpha_4($originalImage is copy, $image is copy, $imageIndex is copy, $alphaInt is copy) {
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


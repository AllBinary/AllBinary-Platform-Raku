# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_AndroidImageUtil;
my $jsf_AndroidImageUtil__instance = Any;

class org::allbinary::media::image::AndroidImageUtil is java::lang::Object {

    submethod TWEAK() { $jci_AndroidImageUtil or org::allbinary::media::image::AndroidImageUtil.jclinit; }

    method jclinit() {
        return if $jci_AndroidImageUtil;
        $jci_AndroidImageUtil = True;
        $jsf_AndroidImageUtil__instance = JR.c('org::allbinary::media::image::AndroidImageUtil').new.jinit_AndroidImageUtil_0();
    }
    method jsget_instance() is rw { $jci_AndroidImageUtil or org::allbinary::media::image::AndroidImageUtil.jclinit; $jsf_AndroidImageUtil__instance }

    method initFields_AndroidImageUtil() {
        self;
    }

    method jinit_AndroidImageUtil_0() {
        self.jinit_Object_0();
        self.initFields_AndroidImageUtil();
        self;
    }
    method getInstance_0() {
        $jci_AndroidImageUtil or org::allbinary::media::image::AndroidImageUtil.jclinit;
        return $jsf_AndroidImageUtil__instance;
    }
    method paintBitmap_3($bitmap is copy, $originalBitmap is copy, $paint is copy) {
        $bitmap.eraseColor_1(JR.c('android::graphics::Color').jsget_TRANSPARENT);
        my $canvas = JR.c('android::graphics::Canvas').new.jinit_Canvas_0();
        $canvas.setBitmap_1($bitmap);
        $canvas.drawBitmap_4($originalBitmap, JR.f32(0.0e0), JR.f32(0.0e0), $paint);
    }
    method paint_3($image is copy, $originalImage is copy, $paint is copy) {
        my $androidImage = $image;
        $androidImage.getBitmap_0().eraseColor_1(JR.c('android::graphics::Color').jsget_TRANSPARENT);
        my $canvas = $androidImage.getCanvas_0();
        my $originalAndroidImage = $originalImage;
        $canvas.drawBitmap_4($originalAndroidImage.getBitmap_0(), JR.f32(0.0e0), JR.f32(0.0e0), $paint);
    }
    method rotate_4($image is copy, $originalImage is copy, $matrix is copy, $paint is copy) {
        my $androidImage = $image;
        $androidImage.getBitmap_0().eraseColor_1(JR.c('android::graphics::Color').jsget_TRANSPARENT);
        my $canvas = $androidImage.getCanvas_0();
        $canvas.concat_1($matrix);
        my $originalAndroidImage = $originalImage;
        $canvas.drawBitmap_4($originalAndroidImage.getBitmap_0(), JR.f32(0.0e0), JR.f32(0.0e0), $paint);
    }
}


JR.register('org::allbinary::media::image::AndroidImageUtil', org::allbinary::media::image::AndroidImageUtil);


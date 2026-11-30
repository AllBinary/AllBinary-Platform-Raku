# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageRotationUtil;
my $jsf_ImageRotationUtil__instance = Any;

class org::allbinary::media::image::ImageRotationUtil is java::lang::Object {
    has $.jf_matrix is rw = Any;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageRotationUtil;
        $jci_ImageRotationUtil = True;
        $jsf_ImageRotationUtil__instance = JR.c('org::allbinary::media::image::ImageRotationUtil').new.jinit_ImageRotationUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; $jsf_ImageRotationUtil__instance }

    method initFields_ImageRotationUtil() {
        $!jf_matrix = JR.c('android::graphics::Matrix').new.jinit_Matrix_0();
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method getInstance_0() {
        $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit;
        return $jsf_ImageRotationUtil__instance;
    }
    method jinit_ImageRotationUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageRotationUtil();
        self;
    }
    method createRotatedImage_2($originalImage is copy, $rotationInDegrees is copy) {
        my $image = JR.c('org::allbinary::media::image::ImageCreationUtil').getInstance_0().createImageWH_2($originalImage.getWidth_0(), $originalImage.getHeight_0());
        if ($image.isMutable_0()) {
            my $bitmap = ($image).getBitmap_0();
            my $width = $bitmap.getWidth_0();
            my $height = $bitmap.getHeight_0();
            $!jf_matrix.setRotate_3(JR.f32($rotationInDegrees), JR.f32((JR.shr($width, 1))), JR.f32((JR.shr($height, 1))));
            my $canvas = ($image).getCanvas_0();
            $canvas.concat_1($!jf_matrix);
            $image.getGraphics_0().drawImage_4($originalImage, 0, 0, $!jf_anchor);
            return $image;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Mutable'));
        }
    }
}


JR.register('org::allbinary::media::image::ImageRotationUtil', org::allbinary::media::image::ImageRotationUtil);


# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageRotationUtil;
my $jsf_ImageRotationUtil__instance = Any;

class org::allbinary::media::image::ImageRotationUtil is java::lang::Object {
    has $.jf_imageJ2SERotationUtil is rw = Any;

    submethod TWEAK() { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageRotationUtil;
        $jci_ImageRotationUtil = True;
        $jsf_ImageRotationUtil__instance = JR.c('org::allbinary::media::image::ImageRotationUtil').new.jinit_ImageRotationUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; $jsf_ImageRotationUtil__instance }

    method initFields_ImageRotationUtil() {
        $!jf_imageJ2SERotationUtil = JR.c('org::allbinary::media::image::ImageJ2SERotationUtil').getInstance_0();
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
    method rotateImage_3($originalImage is copy, $image is copy, $totalAngle is copy) {
        if ($image.isMutable_0()) {
            my $j2seImage = $image;
            my $newBufferedImage = $j2seImage.getImage_0();
            my $originalAwtImage = Any;
            if ($originalImage.isMutable_0()) {
                my $originalJ2SEImage = $originalImage;
                $originalAwtImage = $originalJ2SEImage.getImage_0();
            } else {
                my $originalJ2SEImage = $originalImage;
                $originalAwtImage = $originalJ2SEImage.getImage_0();
            }
            $!jf_imageJ2SERotationUtil.rotateImage_3($originalAwtImage, $newBufferedImage, $totalAngle);
        } else {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('Not Mutable', self, 'getRotatedImage', JR.c('java::lang::Exception').new.jinit_Exception_0());
        }
    }
    method createRotatedImage_2($originalImage is copy, $rotationInDegrees is copy) {
        my $image = JR.c('org::allbinary::media::image::ImageCreationUtil').getInstance_0().createImageWH_2($originalImage.getWidth_0(), $originalImage.getHeight_0());
        if ($image.isMutable_0()) {
            my $originalAwtImage = Any;
            if ($originalImage.isMutable_0()) {
                my $originalJ2SEImage = $originalImage;
                $originalAwtImage = $originalJ2SEImage.getImage_0();
            } else {
                my $originalJ2SEImage = $originalImage;
                $originalAwtImage = $originalJ2SEImage.getImage_0();
            }
            my $j2seImage = $image;
            my $newBufferedImage = $j2seImage.getImage_0();
            my $bufferedImage = $!jf_imageJ2SERotationUtil.createRotatedImage_3($originalAwtImage, $newBufferedImage, $rotationInDegrees);
            return $image;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Mutable'));
        }
    }
}


JR.register('org::allbinary::media::image::ImageRotationUtil', org::allbinary::media::image::ImageRotationUtil);


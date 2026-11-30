# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageRotationUtil;
my $jsf_ImageRotationUtil__instance = Any;

class org::allbinary::media::image::ImageRotationUtil is java::lang::Object {
    has $.jf_imageSwtRotationUtil is rw = Any;
    has $.jf_features is rw = Any;

    submethod TWEAK() { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageRotationUtil;
        $jci_ImageRotationUtil = True;
        $jsf_ImageRotationUtil__instance = JR.c('org::allbinary::media::image::ImageRotationUtil').new.jinit_ImageRotationUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; $jsf_ImageRotationUtil__instance }

    method initFields_ImageRotationUtil() {
        $!jf_imageSwtRotationUtil = JR.c('org::allbinary::media::image::ImageSwtRotationUtil').getInstance_0();
        $!jf_features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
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
        my $originalImage2 = $originalImage;
        if ($!jf_features.isFeature_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL)) {
            if (($image.getType_0() >= JR.c('org::allbinary::image::opengles::OpenGLESImage').jsget_TYPE)) {
                my $openGLESImage = JR.c('org::allbinary::media::image::SwtOpenGLESImageBridge').getOpenGLESImage_1($image);
                $openGLESImage.jf_openGLESImageProperties.jf_angle = $totalAngle;
                return;
            } else {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s((JR.s((JR.s('OpenGL but image is: ') ~ JR.str($image))) ~ JR.s(' type: '))) ~ JR.str($image.getType_0())), self, 'rotateImage');
            }
        }
        my $originalSwtImage = ($originalImage2.getImage_0());
        my $gc = Any;
        my $copySwtImage = Any;
        if ($image.isMutable_0()) {
            my $swtImage = $image;
            $copySwtImage = $swtImage.getImage_0();
            $gc = $swtImage.getGc_0();
            $!jf_imageSwtRotationUtil.rotateImage_4($originalSwtImage, $copySwtImage, $gc, $totalAngle);
        } else {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('No rotation for: ') ~ JR.s($image.toString_0())), self, 'rotateImage');
        }
    }
    method createRotatedImage_2($originalImage is copy, $rotationInDegrees is copy) {
        return $originalImage;
    }
}


JR.register('org::allbinary::media::image::ImageRotationUtil', org::allbinary::media::image::ImageRotationUtil);


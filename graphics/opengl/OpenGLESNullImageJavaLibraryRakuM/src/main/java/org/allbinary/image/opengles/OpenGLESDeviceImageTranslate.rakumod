# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::opengles::OpenGLESImageTranslate;
my $jci_OpenGLESDeviceImageTranslate;

class org::allbinary::image::opengles::OpenGLESDeviceImageTranslate is org::allbinary::image::opengles::OpenGLESImageTranslate {
    has $.jf_translateX is rw = 0e0;
    has $.jf_translateY is rw = 0e0;
    has $.jf_translateX2 is rw = 0e0;
    has $.jf_translateY2 is rw = 0e0;

    submethod TWEAK() { $jci_OpenGLESDeviceImageTranslate or org::allbinary::image::opengles::OpenGLESDeviceImageTranslate.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESDeviceImageTranslate;
        $jci_OpenGLESDeviceImageTranslate = True;
        org::allbinary::image::opengles::OpenGLESImageTranslate.jclinit;
    }

    method initFields_OpenGLESDeviceImageTranslate() {
        $!jf_translateX = JR.f32(0.0e0);
        $!jf_translateY = JR.f32(0.0e0);
        $!jf_translateX2 = JR.f32(0.0e0);
        $!jf_translateY2 = JR.f32(0.0e0);
        self;
    }

    method jinit_OpenGLESDeviceImageTranslate_0() {
        self.jinit_OpenGLESImageTranslate_0();
        self.initFields_OpenGLESDeviceImageTranslate();
        self;
    }
    method translate_4($gl is copy, $openGLESImage is copy, $x is copy, $y is copy) {
        $openGLESImage.jf_imageProcessor.translate_3($gl, JR.f32($!jf_translateX + (JR.f32($openGLESImage.jf_openGLESImageProperties.jf_scaleX * $x))), JR.f32($!jf_translateY + (JR.f32($openGLESImage.jf_openGLESImageProperties.jf_scaleY * $y))));
    }
    method translate2_2($gl is copy, $openGLESImage is copy) {
        $openGLESImage.jf_imageProcessor.translate_3($gl, $!jf_translateX2, $!jf_translateY2);
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESDeviceImageTranslate', org::allbinary::image::opengles::OpenGLESDeviceImageTranslate);


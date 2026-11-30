# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_SwtOpenGLESImageBridge;

class org::allbinary::media::image::SwtOpenGLESImageBridge is java::lang::Object {

    submethod TWEAK() { $jci_SwtOpenGLESImageBridge or org::allbinary::media::image::SwtOpenGLESImageBridge.jclinit; }

    method jclinit() {
        return if $jci_SwtOpenGLESImageBridge;
        $jci_SwtOpenGLESImageBridge = True;
    }

    method initFields_SwtOpenGLESImageBridge() {
        self;
    }
    method jinit_SwtOpenGLESImageBridge_0() {
        self.jinit_Object_0();
        self.initFields_SwtOpenGLESImageBridge();
        self;
    }
    method addImage_2($util is copy, $image is copy) {
        $jci_SwtOpenGLESImageBridge or org::allbinary::media::image::SwtOpenGLESImageBridge.jclinit;
        return $util.addImage_1($image);
    }
    method isCustomScaling_2($util is copy, $image is copy) {
        $jci_SwtOpenGLESImageBridge or org::allbinary::media::image::SwtOpenGLESImageBridge.jclinit;
        return $util.isCustomScaling_1($image);
    }
    method getOpenGLESImage_1($image is copy) {
        $jci_SwtOpenGLESImageBridge or org::allbinary::media::image::SwtOpenGLESImageBridge.jclinit;
        return $image;
    }
    method getBitmapImage_1($image is copy) {
        $jci_SwtOpenGLESImageBridge or org::allbinary::media::image::SwtOpenGLESImageBridge.jclinit;
        return $image.jf_openGLBitmap.getImage_0();
    }
    method asImage_1($image is copy) {
        $jci_SwtOpenGLESImageBridge or org::allbinary::media::image::SwtOpenGLESImageBridge.jclinit;
        return $image;
    }
}


JR.register('org::allbinary::media::image::SwtOpenGLESImageBridge', org::allbinary::media::image::SwtOpenGLESImageBridge);


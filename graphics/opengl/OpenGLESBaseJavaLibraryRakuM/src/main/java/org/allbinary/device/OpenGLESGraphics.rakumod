# Generated Code Do Not Modify
# package org.allbinary.device
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::Graphics;
need org::allbinary::image::opengles::OpenGLSurfaceChangedInterface;
need org::allbinary::device::GraphicsInterface;
my $jci_OpenGLESGraphics;

class org::allbinary::device::OpenGLESGraphics is javax::microedition::lcdui::Graphics does org::allbinary::image::opengles::OpenGLSurfaceChangedInterface does org::allbinary::device::GraphicsInterface {
    has $.jf_commonStrings is rw = Any;
    has $.jf_gl is rw = Any;

    submethod TWEAK() { $jci_OpenGLESGraphics or org::allbinary::device::OpenGLESGraphics.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESGraphics;
        $jci_OpenGLESGraphics = True;
        javax::microedition::lcdui::Graphics.jclinit;
    }

    method initFields_OpenGLESGraphics() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_gl = JR.c('org::allbinary::device::NullGL10').jsget_NULL_GL10;
        self;
    }
    method jinit_OpenGLESGraphics_0() {
        self.jinit_Graphics_0();
        self.initFields_OpenGLESGraphics();
        self;
    }
    method updateGL_1($gl is copy) {
    }
    method set_1($gl is copy) {
    }
    method init_0() {
    }
    method update_0() {
    }
    method setOrthoginalMode_0() {
    }
    method setCameraMode_0() {
    }
    method getGl10_0() {
        return $!jf_gl;
    }
    method setFontDebug_2($font is copy, $fontDebug is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::device::OpenGLESGraphics', org::allbinary::device::OpenGLESGraphics);


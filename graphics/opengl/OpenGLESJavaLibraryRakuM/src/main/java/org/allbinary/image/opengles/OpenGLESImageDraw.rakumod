# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLESImageDraw;
my $jsf_OpenGLESImageDraw__instance = Any;

class org::allbinary::image::opengles::OpenGLESImageDraw is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLESImageDraw or org::allbinary::image::opengles::OpenGLESImageDraw.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESImageDraw;
        $jci_OpenGLESImageDraw = True;
        $jsf_OpenGLESImageDraw__instance = JR.c('org::allbinary::image::opengles::OpenGLESImageDraw').new.jinit_OpenGLESImageDraw_0();
    }
    method jsget_instance() is rw { $jci_OpenGLESImageDraw or org::allbinary::image::opengles::OpenGLESImageDraw.jclinit; $jsf_OpenGLESImageDraw__instance }

    method initFields_OpenGLESImageDraw() {
        self;
    }

    method jinit_OpenGLESImageDraw_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLESImageDraw();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLESImageDraw or org::allbinary::image::opengles::OpenGLESImageDraw.jclinit;
        return $jsf_OpenGLESImageDraw__instance;
    }
    method drawRegion_9($gl is copy, $viewHeight is copy, $x_src is copy, $y_src is copy, $width is copy, $height is copy, $x is copy, $y is copy, $z is copy) {
    }
    method draw_4($gl is copy, $x is copy, $y is copy, $z is copy) {
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESImageDraw', org::allbinary::image::opengles::OpenGLESImageDraw);


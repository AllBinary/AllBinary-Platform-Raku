# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLImageUtilBase;

class org::allbinary::image::opengles::OpenGLImageUtilBase is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLImageUtilBase or org::allbinary::image::opengles::OpenGLImageUtilBase.jclinit; }

    method jclinit() {
        return if $jci_OpenGLImageUtilBase;
        $jci_OpenGLImageUtilBase = True;
    }

    method initFields_OpenGLImageUtilBase() {
        self;
    }

    method jinit_OpenGLImageUtilBase_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLImageUtilBase();
        self;
    }
    method paint_3($alphaBitmap is copy, $originalBitmap is copy, $index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method paint_4($colorBitmap is copy, $originalBitmap is copy, $alpha is copy, $basicColor is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method createImage_1($name is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method createImageFromInputStream_1($inputStream is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::image::opengles::OpenGLImageUtilBase', org::allbinary::image::opengles::OpenGLImageUtilBase);


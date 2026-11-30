# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLVUtilBase;

class org::allbinary::graphics::opengles::OpenGLVUtilBase is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLVUtilBase or org::allbinary::graphics::opengles::OpenGLVUtilBase.jclinit; }

    method jclinit() {
        return if $jci_OpenGLVUtilBase;
        $jci_OpenGLVUtilBase = True;
    }

    method initFields_OpenGLVUtilBase() {
        self;
    }

    method jinit_OpenGLVUtilBase_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLVUtilBase();
        self;
    }
    method glTexEnvix_4($gl is copy, $target is copy, $pname is copy, $param is copy) {
    }
    method glTexParameterix_4($gl is copy, $target is copy, $pname is copy, $param is copy) {
    }
    method glGenerateMipmap_4($gl is copy, $textureId is copy, $target is copy, $generateMipMap is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLVUtilBase', org::allbinary::graphics::opengles::OpenGLVUtilBase);


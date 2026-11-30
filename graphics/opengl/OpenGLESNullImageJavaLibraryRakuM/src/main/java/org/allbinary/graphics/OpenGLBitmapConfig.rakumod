# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLBitmapConfig;

class org::allbinary::graphics::OpenGLBitmapConfig is java::lang::Object {
    has $.jf_bitmapConfig is rw = Any;

    submethod TWEAK() { $jci_OpenGLBitmapConfig or org::allbinary::graphics::OpenGLBitmapConfig.jclinit; }

    method jclinit() {
        return if $jci_OpenGLBitmapConfig;
        $jci_OpenGLBitmapConfig = True;
    }

    method initFields_OpenGLBitmapConfig() {
        self;
    }
    method jinit_OpenGLBitmapConfig_1($bitmapConfig is copy) {
        self.jinit_Object_0();
        self.initFields_OpenGLBitmapConfig();
        $!jf_bitmapConfig = $bitmapConfig;
        self;
    }
}


JR.register('org::allbinary::graphics::OpenGLBitmapConfig', org::allbinary::graphics::OpenGLBitmapConfig);


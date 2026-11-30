# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLObject3dProcessor;

class org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor is java::lang::Object {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_OpenGLObject3dProcessor or org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor.jclinit; }

    method jclinit() {
        return if $jci_OpenGLObject3dProcessor;
        $jci_OpenGLObject3dProcessor = True;
    }

    method initFields_OpenGLObject3dProcessor() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_OpenGLObject3dProcessor_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLObject3dProcessor();
        self;
    }
    method process_2($gl is copy, $object3d is copy) {
    }
    method process_3($gl is copy, $object3d is copy, $index is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor', org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor);


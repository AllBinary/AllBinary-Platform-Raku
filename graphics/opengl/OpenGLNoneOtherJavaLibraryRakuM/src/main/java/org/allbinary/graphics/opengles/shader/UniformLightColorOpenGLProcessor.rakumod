# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor;
my $jci_UniformLightColorOpenGLProcessor;

class org::allbinary::graphics::opengles::shader::UniformLightColorOpenGLProcessor is org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor {

    submethod TWEAK() { $jci_UniformLightColorOpenGLProcessor or org::allbinary::graphics::opengles::shader::UniformLightColorOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_UniformLightColorOpenGLProcessor;
        $jci_UniformLightColorOpenGLProcessor = True;
        org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor.jclinit;
    }

    method initFields_UniformLightColorOpenGLProcessor() {
        self;
    }
    method jinit_UniformLightColorOpenGLProcessor_2($shaderComposite is copy, $handleIndex is copy) {
        self.jinit_OpenGLObject3dProcessor_0();
        self.initFields_UniformLightColorOpenGLProcessor();
        self;
    }
    method process_2($gl is copy, $unused is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::shader::UniformLightColorOpenGLProcessor', org::allbinary::graphics::opengles::shader::UniformLightColorOpenGLProcessor);


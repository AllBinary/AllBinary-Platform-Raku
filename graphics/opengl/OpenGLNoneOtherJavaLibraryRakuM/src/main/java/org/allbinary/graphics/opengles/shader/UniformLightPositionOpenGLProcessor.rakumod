# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor;
my $jci_UniformLightPositionOpenGLProcessor;

class org::allbinary::graphics::opengles::shader::UniformLightPositionOpenGLProcessor is org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor {

    submethod TWEAK() { $jci_UniformLightPositionOpenGLProcessor or org::allbinary::graphics::opengles::shader::UniformLightPositionOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_UniformLightPositionOpenGLProcessor;
        $jci_UniformLightPositionOpenGLProcessor = True;
        org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor.jclinit;
    }

    method initFields_UniformLightPositionOpenGLProcessor() {
        self;
    }
    method jinit_UniformLightPositionOpenGLProcessor_2($shaderComposite is copy, $handleIndex is copy) {
        self.jinit_OpenGLObject3dProcessor_0();
        self.initFields_UniformLightPositionOpenGLProcessor();
        self;
    }
    method process_2($gl is copy, $unused is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::shader::UniformLightPositionOpenGLProcessor', org::allbinary::graphics::opengles::shader::UniformLightPositionOpenGLProcessor);


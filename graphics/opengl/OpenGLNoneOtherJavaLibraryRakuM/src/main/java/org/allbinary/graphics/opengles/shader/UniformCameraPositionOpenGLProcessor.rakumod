# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor;
my $jci_UniformCameraPositionOpenGLProcessor;

class org::allbinary::graphics::opengles::shader::UniformCameraPositionOpenGLProcessor is org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor {

    submethod TWEAK() { $jci_UniformCameraPositionOpenGLProcessor or org::allbinary::graphics::opengles::shader::UniformCameraPositionOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_UniformCameraPositionOpenGLProcessor;
        $jci_UniformCameraPositionOpenGLProcessor = True;
        org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor.jclinit;
    }

    method initFields_UniformCameraPositionOpenGLProcessor() {
        self;
    }
    method jinit_UniformCameraPositionOpenGLProcessor_2($shaderComposite is copy, $handleIndex is copy) {
        self.jinit_OpenGLObject3dProcessor_0();
        self.initFields_UniformCameraPositionOpenGLProcessor();
        self;
    }
    method process_2($gl is copy, $anyType is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::shader::UniformCameraPositionOpenGLProcessor', org::allbinary::graphics::opengles::shader::UniformCameraPositionOpenGLProcessor);


# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor;
my $jci_UniformTextureOpenGLProcessor;

class org::allbinary::graphics::opengles::shader::UniformTextureOpenGLProcessor is org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor {

    submethod TWEAK() { $jci_UniformTextureOpenGLProcessor or org::allbinary::graphics::opengles::shader::UniformTextureOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_UniformTextureOpenGLProcessor;
        $jci_UniformTextureOpenGLProcessor = True;
        org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor.jclinit;
    }

    method initFields_UniformTextureOpenGLProcessor() {
        self;
    }
    method jinit_UniformTextureOpenGLProcessor_2($shaderComposite is copy, $handleIndex is copy) {
        self.jinit_OpenGLObject3dProcessor_0();
        self.initFields_UniformTextureOpenGLProcessor();
        self;
    }
    method process_3($gl is copy, $unused is copy, $index is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::shader::UniformTextureOpenGLProcessor', org::allbinary::graphics::opengles::shader::UniformTextureOpenGLProcessor);


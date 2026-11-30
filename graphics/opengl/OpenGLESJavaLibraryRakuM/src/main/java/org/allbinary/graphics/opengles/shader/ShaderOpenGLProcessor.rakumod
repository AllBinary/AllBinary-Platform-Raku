# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::OpenGLProcessor;
my $jci_ShaderOpenGLProcessor;

class org::allbinary::graphics::opengles::shader::ShaderOpenGLProcessor is org::allbinary::graphics::opengles::OpenGLProcessor {

    submethod TWEAK() { $jci_ShaderOpenGLProcessor or org::allbinary::graphics::opengles::shader::ShaderOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_ShaderOpenGLProcessor;
        $jci_ShaderOpenGLProcessor = True;
        org::allbinary::graphics::opengles::OpenGLProcessor.jclinit;
    }

    method initFields_ShaderOpenGLProcessor() {
        self;
    }
    method jinit_ShaderOpenGLProcessor_0() {
        self.jinit_OpenGLProcessor_0();
        self.initFields_ShaderOpenGLProcessor();
        self;
    }
    method process0_1($gl is copy) {
    }
    method process1_1($gl is copy) {
    }
    method process_1($gl is copy) {
    }
    method process2_1($gl is copy) {
    }
    method process3_1($gl is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::shader::ShaderOpenGLProcessor', org::allbinary::graphics::opengles::shader::ShaderOpenGLProcessor);


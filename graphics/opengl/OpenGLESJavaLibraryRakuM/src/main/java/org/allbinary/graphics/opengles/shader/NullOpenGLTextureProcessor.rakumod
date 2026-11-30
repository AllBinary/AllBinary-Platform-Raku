# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
my $jci_NullOpenGLTextureProcessor;
my $jsf_NullOpenGLTextureProcessor__instance = Any;

class org::allbinary::graphics::opengles::shader::NullOpenGLTextureProcessor is java::lang::Object {

    submethod TWEAK() { $jci_NullOpenGLTextureProcessor or org::allbinary::graphics::opengles::shader::NullOpenGLTextureProcessor.jclinit; }

    method jclinit() {
        return if $jci_NullOpenGLTextureProcessor;
        $jci_NullOpenGLTextureProcessor = True;
        $jsf_NullOpenGLTextureProcessor__instance = JR.c('org::allbinary::graphics::opengles::shader::OpenGLObject3dProcessor').new.jinit_OpenGLObject3dProcessor_0();
    }
    method jsget_instance() is rw { $jci_NullOpenGLTextureProcessor or org::allbinary::graphics::opengles::shader::NullOpenGLTextureProcessor.jclinit; $jsf_NullOpenGLTextureProcessor__instance }

    method initFields_NullOpenGLTextureProcessor() {
        self;
    }

    method jinit_NullOpenGLTextureProcessor_0() {
        self.jinit_Object_0();
        self.initFields_NullOpenGLTextureProcessor();
        self;
    }
    method getInstance_0() {
        $jci_NullOpenGLTextureProcessor or org::allbinary::graphics::opengles::shader::NullOpenGLTextureProcessor.jclinit;
        return $jsf_NullOpenGLTextureProcessor__instance;
    }
}


JR.register('org::allbinary::graphics::opengles::shader::NullOpenGLTextureProcessor', org::allbinary::graphics::opengles::shader::NullOpenGLTextureProcessor);


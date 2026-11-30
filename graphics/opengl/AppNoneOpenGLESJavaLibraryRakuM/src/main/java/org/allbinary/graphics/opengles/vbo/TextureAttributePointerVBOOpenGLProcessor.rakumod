# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.vbo
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor;
my $jci_TextureAttributePointerVBOOpenGLProcessor;
my $jsf_TextureAttributePointerVBOOpenGLProcessor__instance = Any;

class org::allbinary::graphics::opengles::vbo::TextureAttributePointerVBOOpenGLProcessor is org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor {

    submethod TWEAK() { $jci_TextureAttributePointerVBOOpenGLProcessor or org::allbinary::graphics::opengles::vbo::TextureAttributePointerVBOOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_TextureAttributePointerVBOOpenGLProcessor;
        $jci_TextureAttributePointerVBOOpenGLProcessor = True;
        org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor.jclinit;
        $jsf_TextureAttributePointerVBOOpenGLProcessor__instance = JR.c('org::allbinary::graphics::opengles::vbo::TextureAttributePointerVBOOpenGLProcessor').new.jinit_TextureAttributePointerVBOOpenGLProcessor_0();
    }
    method jsget_instance() is rw { $jci_TextureAttributePointerVBOOpenGLProcessor or org::allbinary::graphics::opengles::vbo::TextureAttributePointerVBOOpenGLProcessor.jclinit; $jsf_TextureAttributePointerVBOOpenGLProcessor__instance }

    method initFields_TextureAttributePointerVBOOpenGLProcessor() {
        self;
    }
    method getInstance_0() {
        $jci_TextureAttributePointerVBOOpenGLProcessor or org::allbinary::graphics::opengles::vbo::TextureAttributePointerVBOOpenGLProcessor.jclinit;
        return $jsf_TextureAttributePointerVBOOpenGLProcessor__instance;
    }
    method jinit_TextureAttributePointerVBOOpenGLProcessor_0() {
        self.jinit_ObjectThreedOpenGLProcessor_0();
        self.initFields_TextureAttributePointerVBOOpenGLProcessor();
        self;
    }
    method process_2($gl is copy, $anyType is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::graphics::opengles::vbo::TextureAttributePointerVBOOpenGLProcessor', org::allbinary::graphics::opengles::vbo::TextureAttributePointerVBOOpenGLProcessor);


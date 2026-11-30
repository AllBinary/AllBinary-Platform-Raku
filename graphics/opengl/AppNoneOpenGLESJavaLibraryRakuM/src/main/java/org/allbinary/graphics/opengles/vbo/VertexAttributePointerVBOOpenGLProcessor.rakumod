# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.vbo
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor;
my $jci_VertexAttributePointerVBOOpenGLProcessor;
my $jsf_VertexAttributePointerVBOOpenGLProcessor__instance = Any;

class org::allbinary::graphics::opengles::vbo::VertexAttributePointerVBOOpenGLProcessor is org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor {

    submethod TWEAK() { $jci_VertexAttributePointerVBOOpenGLProcessor or org::allbinary::graphics::opengles::vbo::VertexAttributePointerVBOOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_VertexAttributePointerVBOOpenGLProcessor;
        $jci_VertexAttributePointerVBOOpenGLProcessor = True;
        org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor.jclinit;
        $jsf_VertexAttributePointerVBOOpenGLProcessor__instance = JR.c('org::allbinary::graphics::opengles::vbo::VertexAttributePointerVBOOpenGLProcessor').new.jinit_VertexAttributePointerVBOOpenGLProcessor_0();
    }
    method jsget_instance() is rw { $jci_VertexAttributePointerVBOOpenGLProcessor or org::allbinary::graphics::opengles::vbo::VertexAttributePointerVBOOpenGLProcessor.jclinit; $jsf_VertexAttributePointerVBOOpenGLProcessor__instance }

    method initFields_VertexAttributePointerVBOOpenGLProcessor() {
        self;
    }
    method getInstance_0() {
        $jci_VertexAttributePointerVBOOpenGLProcessor or org::allbinary::graphics::opengles::vbo::VertexAttributePointerVBOOpenGLProcessor.jclinit;
        return $jsf_VertexAttributePointerVBOOpenGLProcessor__instance;
    }
    method jinit_VertexAttributePointerVBOOpenGLProcessor_0() {
        self.jinit_ObjectThreedOpenGLProcessor_0();
        self.initFields_VertexAttributePointerVBOOpenGLProcessor();
        self;
    }
    method process_2($gl is copy, $anyType is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::graphics::opengles::vbo::VertexAttributePointerVBOOpenGLProcessor', org::allbinary::graphics::opengles::vbo::VertexAttributePointerVBOOpenGLProcessor);


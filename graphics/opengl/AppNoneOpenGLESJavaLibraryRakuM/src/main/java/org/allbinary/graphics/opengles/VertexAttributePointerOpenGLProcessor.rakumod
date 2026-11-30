# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor;
my $jci_VertexAttributePointerOpenGLProcessor;
my $jsf_VertexAttributePointerOpenGLProcessor__instance = Any;

class org::allbinary::graphics::opengles::VertexAttributePointerOpenGLProcessor is org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor {

    submethod TWEAK() { $jci_VertexAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::VertexAttributePointerOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_VertexAttributePointerOpenGLProcessor;
        $jci_VertexAttributePointerOpenGLProcessor = True;
        org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor.jclinit;
        $jsf_VertexAttributePointerOpenGLProcessor__instance = JR.c('org::allbinary::graphics::opengles::VertexAttributePointerOpenGLProcessor').new.jinit_VertexAttributePointerOpenGLProcessor_0();
    }
    method jsget_instance() is rw { $jci_VertexAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::VertexAttributePointerOpenGLProcessor.jclinit; $jsf_VertexAttributePointerOpenGLProcessor__instance }

    method initFields_VertexAttributePointerOpenGLProcessor() {
        self;
    }
    method getInstance_0() {
        $jci_VertexAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::VertexAttributePointerOpenGLProcessor.jclinit;
        return $jsf_VertexAttributePointerOpenGLProcessor__instance;
    }
    method jinit_VertexAttributePointerOpenGLProcessor_0() {
        self.jinit_ObjectThreedOpenGLProcessor_0();
        self.initFields_VertexAttributePointerOpenGLProcessor();
        self;
    }
    method process_2($gl is copy, $anyType is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::graphics::opengles::VertexAttributePointerOpenGLProcessor', org::allbinary::graphics::opengles::VertexAttributePointerOpenGLProcessor);


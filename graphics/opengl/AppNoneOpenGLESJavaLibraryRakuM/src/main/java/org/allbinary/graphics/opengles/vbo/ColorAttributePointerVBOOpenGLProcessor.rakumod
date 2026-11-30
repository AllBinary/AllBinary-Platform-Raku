# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.vbo
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor;
my $jci_ColorAttributePointerVBOOpenGLProcessor;
my $jsf_ColorAttributePointerVBOOpenGLProcessor__instance = Any;

class org::allbinary::graphics::opengles::vbo::ColorAttributePointerVBOOpenGLProcessor is org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor {

    submethod TWEAK() { $jci_ColorAttributePointerVBOOpenGLProcessor or org::allbinary::graphics::opengles::vbo::ColorAttributePointerVBOOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_ColorAttributePointerVBOOpenGLProcessor;
        $jci_ColorAttributePointerVBOOpenGLProcessor = True;
        org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor.jclinit;
        $jsf_ColorAttributePointerVBOOpenGLProcessor__instance = JR.c('org::allbinary::graphics::opengles::vbo::ColorAttributePointerVBOOpenGLProcessor').new.jinit_ColorAttributePointerVBOOpenGLProcessor_0();
    }
    method jsget_instance() is rw { $jci_ColorAttributePointerVBOOpenGLProcessor or org::allbinary::graphics::opengles::vbo::ColorAttributePointerVBOOpenGLProcessor.jclinit; $jsf_ColorAttributePointerVBOOpenGLProcessor__instance }

    method initFields_ColorAttributePointerVBOOpenGLProcessor() {
        self;
    }
    method getInstance_0() {
        $jci_ColorAttributePointerVBOOpenGLProcessor or org::allbinary::graphics::opengles::vbo::ColorAttributePointerVBOOpenGLProcessor.jclinit;
        return $jsf_ColorAttributePointerVBOOpenGLProcessor__instance;
    }
    method jinit_ColorAttributePointerVBOOpenGLProcessor_0() {
        self.jinit_ObjectThreedOpenGLProcessor_0();
        self.initFields_ColorAttributePointerVBOOpenGLProcessor();
        self;
    }
    method process_2($gl is copy, $anyType is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::graphics::opengles::vbo::ColorAttributePointerVBOOpenGLProcessor', org::allbinary::graphics::opengles::vbo::ColorAttributePointerVBOOpenGLProcessor);


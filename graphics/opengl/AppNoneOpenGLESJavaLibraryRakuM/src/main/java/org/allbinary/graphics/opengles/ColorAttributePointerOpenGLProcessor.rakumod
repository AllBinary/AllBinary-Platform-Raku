# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor;
my $jci_ColorAttributePointerOpenGLProcessor;
my $jsf_ColorAttributePointerOpenGLProcessor__instance = Any;

class org::allbinary::graphics::opengles::ColorAttributePointerOpenGLProcessor is org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor {

    submethod TWEAK() { $jci_ColorAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::ColorAttributePointerOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_ColorAttributePointerOpenGLProcessor;
        $jci_ColorAttributePointerOpenGLProcessor = True;
        org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor.jclinit;
        $jsf_ColorAttributePointerOpenGLProcessor__instance = JR.c('org::allbinary::graphics::opengles::ColorAttributePointerOpenGLProcessor').new.jinit_ColorAttributePointerOpenGLProcessor_0();
    }
    method jsget_instance() is rw { $jci_ColorAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::ColorAttributePointerOpenGLProcessor.jclinit; $jsf_ColorAttributePointerOpenGLProcessor__instance }

    method initFields_ColorAttributePointerOpenGLProcessor() {
        self;
    }
    method getInstance_0() {
        $jci_ColorAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::ColorAttributePointerOpenGLProcessor.jclinit;
        return $jsf_ColorAttributePointerOpenGLProcessor__instance;
    }
    method jinit_ColorAttributePointerOpenGLProcessor_0() {
        self.jinit_ObjectThreedOpenGLProcessor_0();
        self.initFields_ColorAttributePointerOpenGLProcessor();
        self;
    }
    method process_2($gl is copy, $anyType is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::graphics::opengles::ColorAttributePointerOpenGLProcessor', org::allbinary::graphics::opengles::ColorAttributePointerOpenGLProcessor);


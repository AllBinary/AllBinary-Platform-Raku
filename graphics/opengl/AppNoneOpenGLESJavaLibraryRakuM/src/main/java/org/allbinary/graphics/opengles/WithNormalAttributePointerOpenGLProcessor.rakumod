# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor;
my $jci_WithNormalAttributePointerOpenGLProcessor;
my $jsf_WithNormalAttributePointerOpenGLProcessor__instance = Any;

class org::allbinary::graphics::opengles::WithNormalAttributePointerOpenGLProcessor is org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor {

    submethod TWEAK() { $jci_WithNormalAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::WithNormalAttributePointerOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_WithNormalAttributePointerOpenGLProcessor;
        $jci_WithNormalAttributePointerOpenGLProcessor = True;
        org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor.jclinit;
        $jsf_WithNormalAttributePointerOpenGLProcessor__instance = JR.c('org::allbinary::graphics::opengles::WithNormalAttributePointerOpenGLProcessor').new.jinit_WithNormalAttributePointerOpenGLProcessor_0();
    }
    method jsget_instance() is rw { $jci_WithNormalAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::WithNormalAttributePointerOpenGLProcessor.jclinit; $jsf_WithNormalAttributePointerOpenGLProcessor__instance }

    method initFields_WithNormalAttributePointerOpenGLProcessor() {
        self;
    }
    method getInstance_0() {
        $jci_WithNormalAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::WithNormalAttributePointerOpenGLProcessor.jclinit;
        return $jsf_WithNormalAttributePointerOpenGLProcessor__instance;
    }
    method jinit_WithNormalAttributePointerOpenGLProcessor_0() {
        self.jinit_ObjectThreedOpenGLProcessor_0();
        self.initFields_WithNormalAttributePointerOpenGLProcessor();
        self;
    }
    method process_2($gl is copy, $aObject3d is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::graphics::opengles::WithNormalAttributePointerOpenGLProcessor', org::allbinary::graphics::opengles::WithNormalAttributePointerOpenGLProcessor);


# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor;
my $jci_TextureAttributePointerOpenGLProcessor;
my $jsf_TextureAttributePointerOpenGLProcessor__instance = Any;

class org::allbinary::graphics::opengles::TextureAttributePointerOpenGLProcessor is org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor {

    submethod TWEAK() { $jci_TextureAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::TextureAttributePointerOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_TextureAttributePointerOpenGLProcessor;
        $jci_TextureAttributePointerOpenGLProcessor = True;
        org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor.jclinit;
        $jsf_TextureAttributePointerOpenGLProcessor__instance = JR.c('org::allbinary::graphics::opengles::TextureAttributePointerOpenGLProcessor').new.jinit_TextureAttributePointerOpenGLProcessor_0();
    }
    method jsget_instance() is rw { $jci_TextureAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::TextureAttributePointerOpenGLProcessor.jclinit; $jsf_TextureAttributePointerOpenGLProcessor__instance }

    method initFields_TextureAttributePointerOpenGLProcessor() {
        self;
    }
    method getInstance_0() {
        $jci_TextureAttributePointerOpenGLProcessor or org::allbinary::graphics::opengles::TextureAttributePointerOpenGLProcessor.jclinit;
        return $jsf_TextureAttributePointerOpenGLProcessor__instance;
    }
    method jinit_TextureAttributePointerOpenGLProcessor_0() {
        self.jinit_ObjectThreedOpenGLProcessor_0();
        self.initFields_TextureAttributePointerOpenGLProcessor();
        self;
    }
    method process_2($gl is copy, $anyType is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::graphics::opengles::TextureAttributePointerOpenGLProcessor', org::allbinary::graphics::opengles::TextureAttributePointerOpenGLProcessor);


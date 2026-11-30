# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor;
my $jci_EnableFacesShaderOpenGLProcessor;
my $jsf_EnableFacesShaderOpenGLProcessor__instance = Any;

class org::allbinary::graphics::opengles::EnableFacesShaderOpenGLProcessor is org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor {

    submethod TWEAK() { $jci_EnableFacesShaderOpenGLProcessor or org::allbinary::graphics::opengles::EnableFacesShaderOpenGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_EnableFacesShaderOpenGLProcessor;
        $jci_EnableFacesShaderOpenGLProcessor = True;
        org::allbinary::graphics::threed::min3d::renderer::processor::ObjectThreedOpenGLProcessor.jclinit;
        $jsf_EnableFacesShaderOpenGLProcessor__instance = JR.c('org::allbinary::graphics::opengles::EnableFacesShaderOpenGLProcessor').new.jinit_EnableFacesShaderOpenGLProcessor_0();
    }
    method jsget_instance() is rw { $jci_EnableFacesShaderOpenGLProcessor or org::allbinary::graphics::opengles::EnableFacesShaderOpenGLProcessor.jclinit; $jsf_EnableFacesShaderOpenGLProcessor__instance }

    method initFields_EnableFacesShaderOpenGLProcessor() {
        self;
    }
    method getInstance_0() {
        $jci_EnableFacesShaderOpenGLProcessor or org::allbinary::graphics::opengles::EnableFacesShaderOpenGLProcessor.jclinit;
        return $jsf_EnableFacesShaderOpenGLProcessor__instance;
    }
    method jinit_EnableFacesShaderOpenGLProcessor_0() {
        self.jinit_ObjectThreedOpenGLProcessor_0();
        self.initFields_EnableFacesShaderOpenGLProcessor();
        self;
    }
    method process_2($gl is copy, $anyType is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::EnableFacesShaderOpenGLProcessor', org::allbinary::graphics::opengles::EnableFacesShaderOpenGLProcessor);


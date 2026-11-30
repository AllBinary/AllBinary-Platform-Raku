# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::shader::ShaderUpdater;
my $jci_AppRendererShaderUpdaterFactory;
my $jsf_AppRendererShaderUpdaterFactory__instanceC = Any;

class org::allbinary::graphics::opengles::shader::AppRendererShaderUpdaterFactory is org::allbinary::graphics::opengles::shader::ShaderUpdater {
    has $.jf_NULL_SHADER_COMPOSITE_ARRAY is rw = Any;
    has $.jf_shaderCompositeArray is rw = Any;
    has $.jf_shaderOpenGLProcessorArray is rw = Any;

    submethod TWEAK() { $jci_AppRendererShaderUpdaterFactory or org::allbinary::graphics::opengles::shader::AppRendererShaderUpdaterFactory.jclinit; }

    method jclinit() {
        return if $jci_AppRendererShaderUpdaterFactory;
        $jci_AppRendererShaderUpdaterFactory = True;
        org::allbinary::graphics::opengles::shader::ShaderUpdater.jclinit;
        $jsf_AppRendererShaderUpdaterFactory__instanceC = JR.c('org::allbinary::graphics::opengles::shader::AppRendererShaderUpdaterFactory').new.jinit_AppRendererShaderUpdaterFactory_0();
    }
    method jsget_instanceC() is rw { $jci_AppRendererShaderUpdaterFactory or org::allbinary::graphics::opengles::shader::AppRendererShaderUpdaterFactory.jclinit; $jsf_AppRendererShaderUpdaterFactory__instanceC }

    method initFields_AppRendererShaderUpdaterFactory() {
        $!jf_NULL_SHADER_COMPOSITE_ARRAY = JR.newArray(0, Any);
        $!jf_shaderCompositeArray = $!jf_NULL_SHADER_COMPOSITE_ARRAY;
        $!jf_shaderOpenGLProcessorArray = JR.newArray(0, Any);
        self;
    }

    method jinit_AppRendererShaderUpdaterFactory_0() {
        self.jinit_ShaderUpdater_0();
        self.initFields_AppRendererShaderUpdaterFactory();
        self;
    }
    method getInstance_0() {
        $jci_AppRendererShaderUpdaterFactory or org::allbinary::graphics::opengles::shader::AppRendererShaderUpdaterFactory.jclinit;
        return $jsf_AppRendererShaderUpdaterFactory__instanceC;
    }
    method getTestShaders_0() {
        return $!jf_shaderOpenGLProcessorArray;
    }
    method setShaderComposite_1($object3d is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::shader::AppRendererShaderUpdaterFactory', org::allbinary::graphics::opengles::shader::AppRendererShaderUpdaterFactory);


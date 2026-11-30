# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShaderComposite;

class org::allbinary::graphics::opengles::shader::ShaderComposite is java::lang::Object {
    has $.jf_disableProgramShaderOpenGLProcessor is rw = Any;
    has $.jf_requiresOpenGLVersion is rw = Any;
    has $.jf_shaderArray is rw = Any;
    has $.jf_shaderInitializer is rw = Any;
    has $.jf_compositeShaderUpdater is rw = Any;
    has $.jf_modelViewProjection is rw = Any;
    has $.jf_colorOpenGLProcessor is rw = Any;
    has $.jf_vertexOpenGLProcessor is rw = Any;
    has $.jf_useProgramShaderOpenGLProcessor is rw = Any;
    has $.jf_shaderMatrixOpenGLProcessor is rw = Any;
    has $.jf_colorEnableVertexAttribArrayOpenGLProcessor is rw = Any;
    has $.jf_normalEnableVertexAttribArrayOpenGLProcessor is rw = Any;
    has $.jf_vertexEnableVertexAttribArrayOpenGLProcessor is rw = Any;
    has $.jf_textureEnableVertexAttribArrayOpenGLProcessor is rw = Any;
    has $.jf_colorDisableVertexAttribArrayOpenGLProcessor is rw = Any;
    has $.jf_normalDisableVertexAttribArrayOpenGLProcessor is rw = Any;
    has $.jf_vertexDisableVertexAttribArrayOpenGLProcessor is rw = Any;
    has $.jf_textureDisableVertexAttribArrayOpenGLProcessor is rw = Any;
    has $.jf_uniformLightPositionOpenGLProcessor is rw = Any;
    has $.jf_uniformLightColorOpenGLProcessor is rw = Any;
    has $.jf_uniformCameraPositionOpenGLProcessor is rw = Any;
    has $.jf_uniformTextureUnitOpenGLProcessor is rw = Any;
    has $.jf_programHandle is rw = 0;

    submethod TWEAK() { $jci_ShaderComposite or org::allbinary::graphics::opengles::shader::ShaderComposite.jclinit; }

    method jclinit() {
        return if $jci_ShaderComposite;
        $jci_ShaderComposite = True;
    }

    method initFields_ShaderComposite() {
        $!jf_useProgramShaderOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        $!jf_shaderMatrixOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        $!jf_colorEnableVertexAttribArrayOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        $!jf_normalEnableVertexAttribArrayOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        $!jf_vertexEnableVertexAttribArrayOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        $!jf_textureEnableVertexAttribArrayOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        $!jf_colorDisableVertexAttribArrayOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        $!jf_normalDisableVertexAttribArrayOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        $!jf_vertexDisableVertexAttribArrayOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        $!jf_textureDisableVertexAttribArrayOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        $!jf_uniformLightPositionOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::shader::NullOpenGLTextureProcessor').getInstance_0();
        $!jf_uniformLightColorOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::shader::NullOpenGLTextureProcessor').getInstance_0();
        $!jf_uniformCameraPositionOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::shader::NullOpenGLTextureProcessor').getInstance_0();
        $!jf_uniformTextureUnitOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::shader::NullOpenGLTextureProcessor').getInstance_0();
        self;
    }
    method jinit_ShaderComposite_8($requiresOpenGLVersion is copy, $shaderArray is copy, $compositeShaderUpdater is copy, $shaderInitializer is copy, $modelViewProjection is copy, $colorOpenGLProcessor is copy, $vertexOpenGLProcessor is copy, $disableProgramShaderOpenGLProcessor is copy) {
        self.jinit_Object_0();
        self.initFields_ShaderComposite();
        $!jf_requiresOpenGLVersion = $requiresOpenGLVersion;
        $!jf_shaderArray = $shaderArray;
        $!jf_shaderInitializer = $shaderInitializer;
        $!jf_compositeShaderUpdater = $compositeShaderUpdater;
        $!jf_modelViewProjection = $modelViewProjection;
        $!jf_colorOpenGLProcessor = $colorOpenGLProcessor;
        $!jf_vertexOpenGLProcessor = $vertexOpenGLProcessor;
        $!jf_disableProgramShaderOpenGLProcessor = $disableProgramShaderOpenGLProcessor;
        self;
    }
    method init_1($gl is copy) {
        $!jf_programHandle = $!jf_shaderInitializer.init_3($gl, $!jf_shaderArray, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0());
    }
}


JR.register('org::allbinary::graphics::opengles::shader::ShaderComposite', org::allbinary::graphics::opengles::shader::ShaderComposite);


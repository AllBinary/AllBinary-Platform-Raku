# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::shader::ShaderComposite;
my $jci_PlatformShaderComposite;

class org::allbinary::graphics::opengles::shader::PlatformShaderComposite is org::allbinary::graphics::opengles::shader::ShaderComposite {

    submethod TWEAK() { $jci_PlatformShaderComposite or org::allbinary::graphics::opengles::shader::PlatformShaderComposite.jclinit; }

    method jclinit() {
        return if $jci_PlatformShaderComposite;
        $jci_PlatformShaderComposite = True;
        org::allbinary::graphics::opengles::shader::ShaderComposite.jclinit;
    }

    method initFields_PlatformShaderComposite() {
        self;
    }
    method jinit_PlatformShaderComposite_7($requiresOpenGLVersion is copy, $shaderArray is copy, $compositeShaderUpdater is copy, $shaderInitializer is copy, $modelViewProjection is copy, $colorOpenGLProcessor is copy, $vertexOpenGLProcessor is copy) {
        self.jinit_ShaderComposite_8($requiresOpenGLVersion, $shaderArray, $compositeShaderUpdater, $shaderInitializer, $modelViewProjection, $colorOpenGLProcessor, $vertexOpenGLProcessor, JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0());
        self.initFields_PlatformShaderComposite();
        self;
    }
}


JR.register('org::allbinary::graphics::opengles::shader::PlatformShaderComposite', org::allbinary::graphics::opengles::shader::PlatformShaderComposite);


# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::shader::ShaderComposite;
my $jci_NullShaderComposite;
my $jsf_NullShaderComposite__instance = Any;
my $jci_NullShaderComposite_NullShaderComposite_Anon_instance_1;

class org::allbinary::graphics::opengles::shader::NullShaderComposite is org::allbinary::graphics::opengles::shader::ShaderComposite {

    submethod TWEAK() { $jci_NullShaderComposite or org::allbinary::graphics::opengles::shader::NullShaderComposite.jclinit; }

    method jclinit() {
        return if $jci_NullShaderComposite;
        $jci_NullShaderComposite = True;
        org::allbinary::graphics::opengles::shader::ShaderComposite.jclinit;
        $jsf_NullShaderComposite__instance = JR.c('org::allbinary::graphics::opengles::shader::NullShaderComposite_NullShaderComposite_Anon_instance_1').new.jinit_NullShaderComposite_NullShaderComposite_Anon_instance_1_8(JR.c('org::allbinary::graphics::opengles::OpenGLCapabilities').getInstance_0().jf_VERSION_2_0, [JR.c('org::allbinary::graphics::opengles::shader::Shader').new.jinit_Shader_0(), JR.c('org::allbinary::graphics::opengles::shader::Shader').new.jinit_Shader_0(),], JR.c('org::allbinary::graphics::opengles::shader::CompositeShaderUpdater').getInstance_0(), JR.c('org::allbinary::graphics::opengles::shader::ShaderInitializer').getInstance_0(), JR.c('org::allbinary::graphics::opengles::shader::ModelViewProjection').getInstance_0(), JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0(), JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0(), JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0());
    }
    method jsget_instance() is rw { $jci_NullShaderComposite or org::allbinary::graphics::opengles::shader::NullShaderComposite.jclinit; $jsf_NullShaderComposite__instance }

    method initFields_NullShaderComposite() {
        self;
    }
    method getInstance_0() {
        $jci_NullShaderComposite or org::allbinary::graphics::opengles::shader::NullShaderComposite.jclinit;
        return $jsf_NullShaderComposite__instance;
    }
    method jinit_NullShaderComposite_8($requiresOpenGLVersion is copy, $shaderArray is copy, $compositeShaderUpdater is copy, $shaderInitializer is copy, $modelViewProjection is copy, $colorOpenGLProcessor is copy, $vertexOpenGLProcessor is copy, $disableProgramShaderOpenGLProcessor is copy) {
        self.jinit_ShaderComposite_8($requiresOpenGLVersion, $shaderArray, $compositeShaderUpdater, $shaderInitializer, $modelViewProjection, $colorOpenGLProcessor, $vertexOpenGLProcessor, $disableProgramShaderOpenGLProcessor);
        self.initFields_NullShaderComposite();
        self.jf_useProgramShaderOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        self;
    }
}

class org::allbinary::graphics::opengles::shader::NullShaderComposite_NullShaderComposite_Anon_instance_1 is org::allbinary::graphics::opengles::shader::NullShaderComposite {

    submethod TWEAK() { $jci_NullShaderComposite_NullShaderComposite_Anon_instance_1 or org::allbinary::graphics::opengles::shader::NullShaderComposite_NullShaderComposite_Anon_instance_1.jclinit; }

    method jclinit() {
        return if $jci_NullShaderComposite_NullShaderComposite_Anon_instance_1;
        $jci_NullShaderComposite_NullShaderComposite_Anon_instance_1 = True;
        org::allbinary::graphics::opengles::shader::NullShaderComposite.jclinit;
    }

    method initFields_NullShaderComposite_NullShaderComposite_Anon_instance_1() {
        self;
    }
        method jinit_NullShaderComposite_NullShaderComposite_Anon_instance_1_8($jarg0 is copy, $jarg1 is copy, $jarg2 is copy, $jarg3 is copy, $jarg4 is copy, $jarg5 is copy, $jarg6 is copy, $jarg7 is copy) {
            self.jinit_NullShaderComposite_8($jarg0, $jarg1, $jarg2, $jarg3, $jarg4, $jarg5, $jarg6, $jarg7);
            self.initFields_NullShaderComposite_NullShaderComposite_Anon_instance_1();
            self;
        }
        method init_1($gl is copy) {
        }
}


JR.register('org::allbinary::graphics::opengles::shader::NullShaderComposite', org::allbinary::graphics::opengles::shader::NullShaderComposite);
JR.register('org::allbinary::graphics::opengles::shader::NullShaderComposite_NullShaderComposite_Anon_instance_1', org::allbinary::graphics::opengles::shader::NullShaderComposite_NullShaderComposite_Anon_instance_1);


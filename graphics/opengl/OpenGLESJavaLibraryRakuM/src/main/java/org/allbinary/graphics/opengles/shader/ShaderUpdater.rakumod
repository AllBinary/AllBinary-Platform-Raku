# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShaderUpdater;
my $jsf_ShaderUpdater__instance = Any;

class org::allbinary::graphics::opengles::shader::ShaderUpdater is java::lang::Object {
    has $.jf_commonStrings is rw = Any;
    has $.jf_rendererStrings is rw = Any;

    submethod TWEAK() { $jci_ShaderUpdater or org::allbinary::graphics::opengles::shader::ShaderUpdater.jclinit; }

    method jclinit() {
        return if $jci_ShaderUpdater;
        $jci_ShaderUpdater = True;
        $jsf_ShaderUpdater__instance = JR.c('org::allbinary::graphics::opengles::shader::ShaderUpdater').new.jinit_ShaderUpdater_0();
    }
    method jsget_instance() is rw { $jci_ShaderUpdater or org::allbinary::graphics::opengles::shader::ShaderUpdater.jclinit; $jsf_ShaderUpdater__instance }

    method initFields_ShaderUpdater() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_rendererStrings = JR.c('org::allbinary::graphics::opengles::renderer::RendererStrings').getInstance_0();
        self;
    }

    method jinit_ShaderUpdater_0() {
        self.jinit_Object_0();
        self.initFields_ShaderUpdater();
        self;
    }
    method getInstance_0() {
        $jci_ShaderUpdater or org::allbinary::graphics::opengles::shader::ShaderUpdater.jclinit;
        return $jsf_ShaderUpdater__instance;
    }
    method onSurfaceCreated_2($gl is copy, $eglConfig is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::shader::ShaderUpdater', org::allbinary::graphics::opengles::shader::ShaderUpdater);


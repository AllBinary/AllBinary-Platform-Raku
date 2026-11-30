# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::shader::ShaderInitializer;
my $jci_SimpleShaderInitializer;
my $jsf_SimpleShaderInitializer__instanceC = Any;

class org::allbinary::graphics::opengles::shader::SimpleShaderInitializer is org::allbinary::graphics::opengles::shader::ShaderInitializer {

    submethod TWEAK() { $jci_SimpleShaderInitializer or org::allbinary::graphics::opengles::shader::SimpleShaderInitializer.jclinit; }

    method jclinit() {
        return if $jci_SimpleShaderInitializer;
        $jci_SimpleShaderInitializer = True;
        org::allbinary::graphics::opengles::shader::ShaderInitializer.jclinit;
        $jsf_SimpleShaderInitializer__instanceC = JR.c('org::allbinary::graphics::opengles::shader::SimpleShaderInitializer').new.jinit_SimpleShaderInitializer_0();
    }
    method jsget_instanceC() is rw { $jci_SimpleShaderInitializer or org::allbinary::graphics::opengles::shader::SimpleShaderInitializer.jclinit; $jsf_SimpleShaderInitializer__instanceC }

    method initFields_SimpleShaderInitializer() {
        self;
    }

    method jinit_SimpleShaderInitializer_0() {
        self.jinit_ShaderInitializer_0();
        self.initFields_SimpleShaderInitializer();
        self;
    }
    method getInstance_0() {
        $jci_SimpleShaderInitializer or org::allbinary::graphics::opengles::shader::SimpleShaderInitializer.jclinit;
        return $jsf_SimpleShaderInitializer__instanceC;
    }
}


JR.register('org::allbinary::graphics::opengles::shader::SimpleShaderInitializer', org::allbinary::graphics::opengles::shader::SimpleShaderInitializer);


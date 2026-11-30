# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShaderInitializer;
my $jsf_ShaderInitializer__instance = Any;

class org::allbinary::graphics::opengles::shader::ShaderInitializer is java::lang::Object {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_ShaderInitializer or org::allbinary::graphics::opengles::shader::ShaderInitializer.jclinit; }

    method jclinit() {
        return if $jci_ShaderInitializer;
        $jci_ShaderInitializer = True;
        $jsf_ShaderInitializer__instance = JR.c('org::allbinary::graphics::opengles::shader::ShaderInitializer').new.jinit_ShaderInitializer_0();
    }
    method jsget_instance() is rw { $jci_ShaderInitializer or org::allbinary::graphics::opengles::shader::ShaderInitializer.jclinit; $jsf_ShaderInitializer__instance }

    method initFields_ShaderInitializer() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_ShaderInitializer_0() {
        self.jinit_Object_0();
        self.initFields_ShaderInitializer();
        self;
    }
    method getInstance_0() {
        $jci_ShaderInitializer or org::allbinary::graphics::opengles::shader::ShaderInitializer.jclinit;
        return $jsf_ShaderInitializer__instance;
    }
    method init_3($gl is copy, $shader is copy, $attributeArray is copy) {
        return JR.i32(-1);
    }
}


JR.register('org::allbinary::graphics::opengles::shader::ShaderInitializer', org::allbinary::graphics::opengles::shader::ShaderInitializer);


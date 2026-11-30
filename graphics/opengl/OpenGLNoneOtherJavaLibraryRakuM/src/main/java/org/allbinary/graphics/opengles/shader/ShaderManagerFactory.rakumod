# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShaderManagerFactory;
my $jsf_ShaderManagerFactory__instance = Any;

class org::allbinary::graphics::opengles::shader::ShaderManagerFactory is java::lang::Object {

    submethod TWEAK() { $jci_ShaderManagerFactory or org::allbinary::graphics::opengles::shader::ShaderManagerFactory.jclinit; }

    method jclinit() {
        return if $jci_ShaderManagerFactory;
        $jci_ShaderManagerFactory = True;
        $jsf_ShaderManagerFactory__instance = JR.c('org::allbinary::graphics::opengles::shader::ShaderManagerFactory').new.jinit_ShaderManagerFactory_0();
    }
    method jsget_instance() is rw { $jci_ShaderManagerFactory or org::allbinary::graphics::opengles::shader::ShaderManagerFactory.jclinit; $jsf_ShaderManagerFactory__instance }

    method initFields_ShaderManagerFactory() {
        self;
    }

    method jinit_ShaderManagerFactory_0() {
        self.jinit_Object_0();
        self.initFields_ShaderManagerFactory();
        self;
    }
    method getInstance_0() {
        $jci_ShaderManagerFactory or org::allbinary::graphics::opengles::shader::ShaderManagerFactory.jclinit;
        return $jsf_ShaderManagerFactory__instance;
    }
    method create_0() {
        return JR.c('org::allbinary::graphics::opengles::shader::ShaderManager').getInstance_0();
    }
}


JR.register('org::allbinary::graphics::opengles::shader::ShaderManagerFactory', org::allbinary::graphics::opengles::shader::ShaderManagerFactory);


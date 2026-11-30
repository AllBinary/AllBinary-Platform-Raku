# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
my $jci_LoadedShaderManager;
my $jsf_LoadedShaderManager__instance = Any;

class org::allbinary::graphics::opengles::shader::LoadedShaderManager is java::lang::Object {

    submethod TWEAK() { $jci_LoadedShaderManager or org::allbinary::graphics::opengles::shader::LoadedShaderManager.jclinit; }

    method jclinit() {
        return if $jci_LoadedShaderManager;
        $jci_LoadedShaderManager = True;
        $jsf_LoadedShaderManager__instance = JR.c('org::allbinary::graphics::opengles::shader::ShaderManager').new.jinit_ShaderManager_2(JR.i32(-1), JR.i32(-1));
    }
    method jsget_instance() is rw { $jci_LoadedShaderManager or org::allbinary::graphics::opengles::shader::LoadedShaderManager.jclinit; $jsf_LoadedShaderManager__instance }

    method initFields_LoadedShaderManager() {
        self;
    }

    method jinit_LoadedShaderManager_0() {
        self.jinit_Object_0();
        self.initFields_LoadedShaderManager();
        self;
    }
    method getInstance_0() {
        $jci_LoadedShaderManager or org::allbinary::graphics::opengles::shader::LoadedShaderManager.jclinit;
        return $jsf_LoadedShaderManager__instance;
    }
}


JR.register('org::allbinary::graphics::opengles::shader::LoadedShaderManager', org::allbinary::graphics::opengles::shader::LoadedShaderManager);


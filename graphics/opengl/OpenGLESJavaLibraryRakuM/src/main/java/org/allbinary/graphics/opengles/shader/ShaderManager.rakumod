# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShaderManager;
my $jsf_ShaderManager__instance = Any;

class org::allbinary::graphics::opengles::shader::ShaderManager is java::lang::Object {
    has $.jf_commonStrings is rw = Any;
    has $.jf_LOAD_SHADER is rw = Any;
    has $.jf___VERSION__ is rw = Any;
    has $.jf_GL_VERTEX_SHADER is rw = 0;
    has $.jf_GL_FRAGMENT_SHADER is rw = 0;

    submethod TWEAK() { $jci_ShaderManager or org::allbinary::graphics::opengles::shader::ShaderManager.jclinit; }

    method jclinit() {
        return if $jci_ShaderManager;
        $jci_ShaderManager = True;
        $jsf_ShaderManager__instance = JR.c('org::allbinary::graphics::opengles::shader::ShaderManager').new.jinit_ShaderManager_2(JR.i32(-1), JR.i32(-1));
    }
    method jsget_instance() is rw { $jci_ShaderManager or org::allbinary::graphics::opengles::shader::ShaderManager.jclinit; $jsf_ShaderManager__instance }

    method initFields_ShaderManager() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_LOAD_SHADER = 'loadShader';
        $!jf___VERSION__ = '__VERSION__';
        self;
    }
    method getInstance_0() {
        $jci_ShaderManager or org::allbinary::graphics::opengles::shader::ShaderManager.jclinit;
        return $jsf_ShaderManager__instance;
    }
    method jinit_ShaderManager_2($GL_VERTEX_SHADER is copy, $GL_FRAGMENT_SHADER is copy) {
        self.jinit_Object_0();
        self.initFields_ShaderManager();
        $!jf_GL_VERTEX_SHADER = $GL_VERTEX_SHADER;
        $!jf_GL_FRAGMENT_SHADER = $GL_FRAGMENT_SHADER;
        self;
    }
    method load_4($gl is copy, $resource is copy, $shaderAsStringArray is copy, $shaderType is copy) {
        return JR.i32(-1);
    }
    method loadShader_4($gl is copy, $resource is copy, $stringList is copy, $shaderType is copy) {
        return JR.i32(-1);
    }
}


JR.register('org::allbinary::graphics::opengles::shader::ShaderManager', org::allbinary::graphics::opengles::shader::ShaderManager);


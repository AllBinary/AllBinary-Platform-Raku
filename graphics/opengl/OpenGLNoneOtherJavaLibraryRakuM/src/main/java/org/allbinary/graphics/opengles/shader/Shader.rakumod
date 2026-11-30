# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
my $jci_Shader;

class org::allbinary::graphics::opengles::shader::Shader is java::lang::Object {
    has $.jf_shaderName is rw = Any;
    has $.jf_shaderStringList is rw = Any;
    has $.jf_shaderAsString is rw = Any;
    has $.jf_shaderHandle is rw = 0;

    submethod TWEAK() { $jci_Shader or org::allbinary::graphics::opengles::shader::Shader.jclinit; }

    method jclinit() {
        return if $jci_Shader;
        $jci_Shader = True;
    }

    method initFields_Shader() {
        $!jf_shaderName = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_shaderStringList = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        $!jf_shaderAsString = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }

    method jinit_Shader_0() {
        self.jinit_Object_0();
        self.initFields_Shader();
        self;
    }
}


JR.register('org::allbinary::graphics::opengles::shader::Shader', org::allbinary::graphics::opengles::shader::Shader);


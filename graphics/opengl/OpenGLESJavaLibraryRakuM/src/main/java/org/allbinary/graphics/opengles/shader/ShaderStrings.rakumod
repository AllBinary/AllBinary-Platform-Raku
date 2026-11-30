# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShaderStrings;
my $jsf_ShaderStrings__instance = Any;

class org::allbinary::graphics::opengles::shader::ShaderStrings is java::lang::Object {
    has $.jf_NO_PROGRAM_HANDLE is rw = Any;
    has $.jf_UNIFORM_BLOCK_HANDLE is rw = Any;
    has $.jf_UNIFORM_HANDLE is rw = Any;
    has $.jf_UNIFORM_ATTRIBUTE_HANDLE is rw = Any;

    submethod TWEAK() { $jci_ShaderStrings or org::allbinary::graphics::opengles::shader::ShaderStrings.jclinit; }

    method jclinit() {
        return if $jci_ShaderStrings;
        $jci_ShaderStrings = True;
        $jsf_ShaderStrings__instance = JR.c('org::allbinary::graphics::opengles::shader::ShaderStrings').new.jinit_ShaderStrings_0();
    }
    method jsget_instance() is rw { $jci_ShaderStrings or org::allbinary::graphics::opengles::shader::ShaderStrings.jclinit; $jsf_ShaderStrings__instance }

    method initFields_ShaderStrings() {
        $!jf_NO_PROGRAM_HANDLE = 'No program handle';
        $!jf_UNIFORM_BLOCK_HANDLE = 'Uniform Block Handle: ';
        $!jf_UNIFORM_HANDLE = 'Uniform Handle: ';
        $!jf_UNIFORM_ATTRIBUTE_HANDLE = 'Uniform Attribute Handle: ';
        self;
    }

    method jinit_ShaderStrings_0() {
        self.jinit_Object_0();
        self.initFields_ShaderStrings();
        self;
    }
    method getInstance_0() {
        $jci_ShaderStrings or org::allbinary::graphics::opengles::shader::ShaderStrings.jclinit;
        return $jsf_ShaderStrings__instance;
    }
}


JR.register('org::allbinary::graphics::opengles::shader::ShaderStrings', org::allbinary::graphics::opengles::shader::ShaderStrings);


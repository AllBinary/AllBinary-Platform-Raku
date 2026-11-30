# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLCapabilities;
my $jsf_OpenGLCapabilities__instance = Any;

class org::allbinary::graphics::opengles::OpenGLCapabilities is java::lang::Object {
    has $.jf_CUSTOM_GL_SURFACE_VIEW is rw = False;
    has $.jf_VERSION_1_0 is rw = Any;
    has $.jf_VERSION_1_1 is rw = Any;
    has $.jf_VERSION_2_0 is rw = Any;
    has $.jf_VERSION_3_0 is rw = Any;
    has $.jf_VERSION_3_1 is rw = Any;
    has $.jf_VERSION_3_2 is rw = Any;
    has $.jf_VERSION_HIGHER_THAN_EXISTS is rw = Any;
    has $.jf_glVersion is rw = Any;
    has $.jf_shaderVersion is rw = 0;
    has $.jf_glInstanceVersion is rw = Any;
    has $.jf_maxTextureSize is rw = 0;

    submethod TWEAK() { $jci_OpenGLCapabilities or org::allbinary::graphics::opengles::OpenGLCapabilities.jclinit; }

    method jclinit() {
        return if $jci_OpenGLCapabilities;
        $jci_OpenGLCapabilities = True;
        $jsf_OpenGLCapabilities__instance = JR.c('org::allbinary::graphics::opengles::OpenGLCapabilities').new.jinit_OpenGLCapabilities_0();
    }
    method jsget_instance() is rw { $jci_OpenGLCapabilities or org::allbinary::graphics::opengles::OpenGLCapabilities.jclinit; $jsf_OpenGLCapabilities__instance }

    method initFields_OpenGLCapabilities() {
        $!jf_CUSTOM_GL_SURFACE_VIEW = True;
        $!jf_VERSION_1_0 = '1.0';
        $!jf_VERSION_1_1 = '1.1';
        $!jf_VERSION_2_0 = '2.0';
        $!jf_VERSION_3_0 = '3.0';
        $!jf_VERSION_3_1 = '3.1';
        $!jf_VERSION_3_2 = '3.2';
        $!jf_VERSION_HIGHER_THAN_EXISTS = '999.999';
        $!jf_glVersion = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_shaderVersion = 0;
        $!jf_glInstanceVersion = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_maxTextureSize = 64;
        self;
    }
    method getInstance_0() {
        $jci_OpenGLCapabilities or org::allbinary::graphics::opengles::OpenGLCapabilities.jclinit;
        return $jsf_OpenGLCapabilities__instance;
    }
    method jinit_OpenGLCapabilities_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLCapabilities();
        self;
    }
    method isInitialized_0() {
        return True;
    }
    method initCapabilities_1($gl is copy) {
    }
    method isGlExtensionDrawTexture_0() {
        return False;
    }
    method getGlVersion_0() {
        return $!jf_glVersion;
    }
    method isVertexBufferObjectSupport_0() {
        return False;
    }
    method isTextureSizeValid_1($widthAndHeight is copy) {
        return True;
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLCapabilities', org::allbinary::graphics::opengles::OpenGLCapabilities);


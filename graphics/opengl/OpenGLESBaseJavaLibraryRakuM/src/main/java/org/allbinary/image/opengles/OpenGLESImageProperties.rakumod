# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLESImageProperties;

class org::allbinary::image::opengles::OpenGLESImageProperties is java::lang::Object {
    has $.jf_textureID is rw = 0;
    has $.jf_scaleX is rw = 0e0;
    has $.jf_scaleY is rw = 0e0;
    has $.jf_scaleX2 is rw = 0e0;
    has $.jf_scaleY2 is rw = 0e0;
    has $.jf_angle is rw = 0;
    has $.jf_redf is rw = 0e0;
    has $.jf_greenf is rw = 0e0;
    has $.jf_bluef is rw = 0e0;
    has $.jf_alphaf is rw = 0e0;

    submethod TWEAK() { $jci_OpenGLESImageProperties or org::allbinary::image::opengles::OpenGLESImageProperties.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESImageProperties;
        $jci_OpenGLESImageProperties = True;
    }

    method initFields_OpenGLESImageProperties() {
        $!jf_textureID = JR.i32(-1);
        $!jf_scaleX = JR.f32(1.0e0);
        $!jf_scaleY = JR.f32(1.0e0);
        $!jf_scaleX2 = JR.f32(1.0e0);
        $!jf_scaleY2 = JR.f32(1.0e0);
        $!jf_redf = JR.f32(1.0e0);
        $!jf_greenf = JR.f32(1.0e0);
        $!jf_bluef = JR.f32(1.0e0);
        $!jf_alphaf = JR.f32(1.0e0);
        self;
    }

    method jinit_OpenGLESImageProperties_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLESImageProperties();
        self;
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESImageProperties', org::allbinary::image::opengles::OpenGLESImageProperties);


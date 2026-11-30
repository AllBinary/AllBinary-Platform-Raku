# Generated Code Do Not Modify
# package org.allbinary.media
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScaleProperties;
my $jsf_ScaleProperties__instance = Any;

class org::allbinary::media::ScaleProperties is java::lang::Object {
    has $.jf_scaleX is rw = 0e0;
    has $.jf_scaleY is rw = 0e0;
    has $.jf_scaleWidth is rw = 0;
    has $.jf_scaleHeight is rw = 0;
    has $.jf_shouldScale is rw = False;

    submethod TWEAK() { $jci_ScaleProperties or org::allbinary::media::ScaleProperties.jclinit; }

    method jclinit() {
        return if $jci_ScaleProperties;
        $jci_ScaleProperties = True;
        $jsf_ScaleProperties__instance = JR.c('org::allbinary::media::ScaleProperties').new.jinit_ScaleProperties_0();
    }
    method jsget_instance() is rw { $jci_ScaleProperties or org::allbinary::media::ScaleProperties.jclinit; $jsf_ScaleProperties__instance }

    method initFields_ScaleProperties() {
        $!jf_scaleX = JR.f32(1.0e0);
        $!jf_scaleY = JR.f32(1.0e0);
        self;
    }

    method jinit_ScaleProperties_0() {
        self.jinit_Object_0();
        self.initFields_ScaleProperties();
        self;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_COLON_SEP).appendboolean_1($!jf_shouldScale).append_1('scaleX: ').appendfloat_1($!jf_scaleX).append_1('scaleY: ').appendfloat_1($!jf_scaleY).append_1('scaleWidth: ').appendint_1($!jf_scaleWidth).append_1('scaleHeight: ').appendint_1($!jf_scaleHeight).toString_0();
    }
}


JR.register('org::allbinary::media::ScaleProperties', org::allbinary::media::ScaleProperties);


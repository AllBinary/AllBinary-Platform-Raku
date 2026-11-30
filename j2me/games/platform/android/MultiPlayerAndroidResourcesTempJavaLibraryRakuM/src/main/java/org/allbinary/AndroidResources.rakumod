# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_AndroidResources;
my $jsf_AndroidResources__instance = Any;

class org::allbinary::AndroidResources is java::lang::Object {
    has $.jf_drawable is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_layout is rw = Any;
    has $.jf_raw is rw = Any;
    has $.jf_string is rw = Any;

    submethod TWEAK() { $jci_AndroidResources or org::allbinary::AndroidResources.jclinit; }

    method jclinit() {
        return if $jci_AndroidResources;
        $jci_AndroidResources = True;
        $jsf_AndroidResources__instance = JR.c('org::allbinary::AndroidResources').new.jinit_AndroidResources_0();
    }
    method jsget_instance() is rw { $jci_AndroidResources or org::allbinary::AndroidResources.jclinit; $jsf_AndroidResources__instance }

    method initFields_AndroidResources() {
        $!jf_drawable = JR.c('org::allbinary::R_drawable').new.jinit_R_drawable_0();
        $!jf_id = JR.c('org::allbinary::R_id').new.jinit_R_id_0();
        $!jf_layout = JR.c('org::allbinary::R_layout').new.jinit_R_layout_0();
        $!jf_raw = JR.c('org::allbinary::R_raw').new.jinit_R_raw_0();
        $!jf_string = JR.c('org::allbinary::R_string').new.jinit_R_string_0();
        self;
    }

    method jinit_AndroidResources_0() {
        self.jinit_Object_0();
        self.initFields_AndroidResources();
        self;
    }
    method getInstance_0() {
        $jci_AndroidResources or org::allbinary::AndroidResources.jclinit;
        return $jsf_AndroidResources__instance;
    }
}


JR.register('org::allbinary::AndroidResources', org::allbinary::AndroidResources);


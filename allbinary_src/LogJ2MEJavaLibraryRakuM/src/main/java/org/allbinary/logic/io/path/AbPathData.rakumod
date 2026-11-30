# Generated Code Do Not Modify
# package org.allbinary.logic.io.path
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbPathData;
my $jsf_AbPathData__instance = Any;

class org::allbinary::logic::io::path::AbPathData is java::lang::Object {
    has $.jf_EXTENSION_SEP is rw = Any;
    has $.jf_SEPARATORCHAR is rw = 0;
    has $.jf_SEPARATOR is rw = Any;

    submethod TWEAK() { $jci_AbPathData or org::allbinary::logic::io::path::AbPathData.jclinit; }

    method jclinit() {
        return if $jci_AbPathData;
        $jci_AbPathData = True;
        $jsf_AbPathData__instance = JR.c('org::allbinary::logic::io::path::AbPathData').new.jinit_AbPathData_0();
    }
    method jsget_instance() is rw { $jci_AbPathData or org::allbinary::logic::io::path::AbPathData.jclinit; $jsf_AbPathData__instance }

    method initFields_AbPathData() {
        $!jf_EXTENSION_SEP = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_PERIOD;
        $!jf_SEPARATORCHAR = 47;
        $!jf_SEPARATOR = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_FORWARD_SLASH;
        self;
    }
    method getInstance_0() {
        $jci_AbPathData or org::allbinary::logic::io::path::AbPathData.jclinit;
        return $jsf_AbPathData__instance;
    }
    method jinit_AbPathData_0() {
        self.jinit_Object_0();
        self.initFields_AbPathData();
        self;
    }
}


JR.register('org::allbinary::logic::io::path::AbPathData', org::allbinary::logic::io::path::AbPathData);


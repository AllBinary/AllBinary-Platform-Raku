# Generated Code Do Not Modify
# package org.allbinary.logic.string
use v6.d;
need JR;
need java::lang::Object;
my $jci_ServletStrings;
my $jsf_ServletStrings__instance = Any;

class org::allbinary::logic::string::ServletStrings is java::lang::Object {
    has $.jf_DOPOST is rw = Any;
    has $.jf_DOGET is rw = Any;
    has $.jf_REQUEST_EXCEPTION is rw = Any;

    submethod TWEAK() { $jci_ServletStrings or org::allbinary::logic::string::ServletStrings.jclinit; }

    method jclinit() {
        return if $jci_ServletStrings;
        $jci_ServletStrings = True;
        $jsf_ServletStrings__instance = JR.c('org::allbinary::logic::string::ServletStrings').new.jinit_ServletStrings_0();
    }
    method jsget_instance() is rw { $jci_ServletStrings or org::allbinary::logic::string::ServletStrings.jclinit; $jsf_ServletStrings__instance }

    method initFields_ServletStrings() {
        $!jf_DOPOST = 'doPost';
        $!jf_DOGET = 'doGet';
        $!jf_REQUEST_EXCEPTION = 'Request Failed';
        self;
    }

    method jinit_ServletStrings_0() {
        self.jinit_Object_0();
        self.initFields_ServletStrings();
        self;
    }
    method getInstance_0() {
        $jci_ServletStrings or org::allbinary::logic::string::ServletStrings.jclinit;
        return $jsf_ServletStrings__instance;
    }
}


JR.register('org::allbinary::logic::string::ServletStrings', org::allbinary::logic::string::ServletStrings);


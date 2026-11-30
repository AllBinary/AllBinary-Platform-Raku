# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http
use v6.d;
need JR;
need java::lang::Object;
my $jci_HttpData;
my $jsf_HttpData__instance = Any;

class org::allbinary::logic::communication::http::HttpData is java::lang::Object {
    has $.jf_EQUALS is rw = Any;
    has $.jf_PARAM_SEP is rw = Any;
    has $.jf_URL_PARAM_SEP is rw = Any;
    has $.jf_URL_LABEL is rw = Any;

    submethod TWEAK() { $jci_HttpData or org::allbinary::logic::communication::http::HttpData.jclinit; }

    method jclinit() {
        return if $jci_HttpData;
        $jci_HttpData = True;
        $jsf_HttpData__instance = JR.c('org::allbinary::logic::communication::http::HttpData').new.jinit_HttpData_0();
    }
    method jsget_instance() is rw { $jci_HttpData or org::allbinary::logic::communication::http::HttpData.jclinit; $jsf_HttpData__instance }

    method initFields_HttpData() {
        $!jf_URL_LABEL = 'Url: ';
        self;
    }
    method getInstance_0() {
        $jci_HttpData or org::allbinary::logic::communication::http::HttpData.jclinit;
        return $jsf_HttpData__instance;
    }
    method jinit_HttpData_0() {
        self.jinit_Object_0();
        self.initFields_HttpData();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_EQUALS = $commonSeps.jf_EQUALS;
        $!jf_PARAM_SEP = $commonSeps.jf_AMPERSAND;
        $!jf_URL_PARAM_SEP = $commonSeps.jf_QUESTION;
        self;
    }
}


JR.register('org::allbinary::logic::communication::http::HttpData', org::allbinary::logic::communication::http::HttpData);


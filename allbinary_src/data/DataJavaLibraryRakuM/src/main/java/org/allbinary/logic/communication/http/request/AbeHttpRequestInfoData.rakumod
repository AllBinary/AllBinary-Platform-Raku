# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbeHttpRequestInfoData;
my $jsf_AbeHttpRequestInfoData__instance = Any;

class org::allbinary::logic::communication::http::request::AbeHttpRequestInfoData is java::lang::Object {
    has $.jf_HTTP_USER_AGENT is rw = Any;
    has $.jf_REMOTE_ADDRESS is rw = Any;
    has $.jf_REMOTE_HOST is rw = Any;
    has $.jf_REMOTE_HOST_BY_ADDRESS is rw = Any;
    has $.jf_REMOTE_PORT is rw = Any;
    has $.jf_REQUEST_FILE_PATH is rw = Any;

    submethod TWEAK() { $jci_AbeHttpRequestInfoData or org::allbinary::logic::communication::http::request::AbeHttpRequestInfoData.jclinit; }

    method jclinit() {
        return if $jci_AbeHttpRequestInfoData;
        $jci_AbeHttpRequestInfoData = True;
        $jsf_AbeHttpRequestInfoData__instance = JR.c('org::allbinary::logic::communication::http::request::AbeHttpRequestInfoData').new.jinit_AbeHttpRequestInfoData_0();
    }
    method jsget_instance() is rw { $jci_AbeHttpRequestInfoData or org::allbinary::logic::communication::http::request::AbeHttpRequestInfoData.jclinit; $jsf_AbeHttpRequestInfoData__instance }

    method initFields_AbeHttpRequestInfoData() {
        $!jf_HTTP_USER_AGENT = 'HTTP_USER_AGENT';
        $!jf_REMOTE_ADDRESS = 'REMOTE_ADDRESS';
        $!jf_REMOTE_HOST = 'REMOTE_HOST';
        $!jf_REMOTE_HOST_BY_ADDRESS = 'REMOTE_HOST_BY_ADDRESS';
        $!jf_REMOTE_PORT = 'REMOTE_PORT';
        $!jf_REQUEST_FILE_PATH = 'REQUEST_FILE_PATH';
        self;
    }
    method getInstance_0() {
        $jci_AbeHttpRequestInfoData or org::allbinary::logic::communication::http::request::AbeHttpRequestInfoData.jclinit;
        return $jsf_AbeHttpRequestInfoData__instance;
    }
    method jinit_AbeHttpRequestInfoData_0() {
        self.jinit_Object_0();
        self.initFields_AbeHttpRequestInfoData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::http::request::AbeHttpRequestInfoData', org::allbinary::logic::communication::http::request::AbeHttpRequestInfoData);


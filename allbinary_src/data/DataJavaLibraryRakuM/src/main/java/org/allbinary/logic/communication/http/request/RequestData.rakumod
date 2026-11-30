# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
use v6.d;
need JR;
need java::lang::Object;
my $jci_RequestData;
my $jsf_RequestData__REQUEST = 'REQUESTDATA_REQUEST';
my $jsf_RequestData__PARAMETER = 'REQUESTDATA_PARAMETER';
my $jsf_RequestData__VIEWS = 'REQUESTDATA_VIEWS';
my $jsf_RequestData__VISITORS = 'REQUESTDATA_VISITORS';

class org::allbinary::logic::communication::http::request::RequestData is java::lang::Object {

    submethod TWEAK() { $jci_RequestData or org::allbinary::logic::communication::http::request::RequestData.jclinit; }

    method jclinit() {
        return if $jci_RequestData;
        $jci_RequestData = True;
    }
    method jsget_REQUEST() is rw { $jci_RequestData or org::allbinary::logic::communication::http::request::RequestData.jclinit; $jsf_RequestData__REQUEST }
    method jsget_PARAMETER() is rw { $jci_RequestData or org::allbinary::logic::communication::http::request::RequestData.jclinit; $jsf_RequestData__PARAMETER }
    method jsget_VIEWS() is rw { $jci_RequestData or org::allbinary::logic::communication::http::request::RequestData.jclinit; $jsf_RequestData__VIEWS }
    method jsget_VISITORS() is rw { $jci_RequestData or org::allbinary::logic::communication::http::request::RequestData.jclinit; $jsf_RequestData__VISITORS }

    method initFields_RequestData() {
        self;
    }
    method jinit_RequestData_0() {
        self.jinit_Object_0();
        self.initFields_RequestData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::http::request::RequestData', org::allbinary::logic::communication::http::request::RequestData);


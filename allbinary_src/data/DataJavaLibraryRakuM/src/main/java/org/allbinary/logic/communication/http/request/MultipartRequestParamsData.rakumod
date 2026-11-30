# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
use v6.d;
need JR;
need java::lang::Object;
my $jci_MultipartRequestParamsData;
my $jsf_MultipartRequestParamsData__HASHMAP = 'MULTIPART_REQUEST_HASHMAP';

class org::allbinary::logic::communication::http::request::MultipartRequestParamsData is java::lang::Object {

    submethod TWEAK() { $jci_MultipartRequestParamsData or org::allbinary::logic::communication::http::request::MultipartRequestParamsData.jclinit; }

    method jclinit() {
        return if $jci_MultipartRequestParamsData;
        $jci_MultipartRequestParamsData = True;
    }
    method jsget_HASHMAP() is rw { $jci_MultipartRequestParamsData or org::allbinary::logic::communication::http::request::MultipartRequestParamsData.jclinit; $jsf_MultipartRequestParamsData__HASHMAP }

    method initFields_MultipartRequestParamsData() {
        self;
    }
    method jinit_MultipartRequestParamsData_0() {
        self.jinit_Object_0();
        self.initFields_MultipartRequestParamsData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::http::request::MultipartRequestParamsData', org::allbinary::logic::communication::http::request::MultipartRequestParamsData);


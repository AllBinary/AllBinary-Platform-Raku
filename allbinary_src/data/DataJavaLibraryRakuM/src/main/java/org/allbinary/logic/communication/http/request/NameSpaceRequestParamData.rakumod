# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
use v6.d;
need JR;
need java::lang::Object;
my $jci_NameSpaceRequestParamData;
my $jsf_NameSpaceRequestParamData__NAME = 'NAMESPACE_REQUESTDATA_NAME';
my $jsf_NameSpaceRequestParamData__VALUE = 'INPUT_VALUE';
my $jsf_NameSpaceRequestParamData__PROPERTIES = '_PROPERTIES_';
my $jsf_NameSpaceRequestParamData__SEP = '_DOT_';
my $jsf_NameSpaceRequestParamData__PROPERTIESSEPARATOR = '_PROPDOT_';
my $jsf_NameSpaceRequestParamData__DOCUMENT = 'NAMESPACE_REQUESTDATA_DOCUMENT';

class org::allbinary::logic::communication::http::request::NameSpaceRequestParamData is java::lang::Object {

    submethod TWEAK() { $jci_NameSpaceRequestParamData or org::allbinary::logic::communication::http::request::NameSpaceRequestParamData.jclinit; }

    method jclinit() {
        return if $jci_NameSpaceRequestParamData;
        $jci_NameSpaceRequestParamData = True;
    }
    method jsget_NAME() is rw { $jci_NameSpaceRequestParamData or org::allbinary::logic::communication::http::request::NameSpaceRequestParamData.jclinit; $jsf_NameSpaceRequestParamData__NAME }
    method jsget_VALUE() is rw { $jci_NameSpaceRequestParamData or org::allbinary::logic::communication::http::request::NameSpaceRequestParamData.jclinit; $jsf_NameSpaceRequestParamData__VALUE }
    method jsget_PROPERTIES() is rw { $jci_NameSpaceRequestParamData or org::allbinary::logic::communication::http::request::NameSpaceRequestParamData.jclinit; $jsf_NameSpaceRequestParamData__PROPERTIES }
    method jsget_SEP() is rw { $jci_NameSpaceRequestParamData or org::allbinary::logic::communication::http::request::NameSpaceRequestParamData.jclinit; $jsf_NameSpaceRequestParamData__SEP }
    method jsget_PROPERTIESSEPARATOR() is rw { $jci_NameSpaceRequestParamData or org::allbinary::logic::communication::http::request::NameSpaceRequestParamData.jclinit; $jsf_NameSpaceRequestParamData__PROPERTIESSEPARATOR }
    method jsget_DOCUMENT() is rw { $jci_NameSpaceRequestParamData or org::allbinary::logic::communication::http::request::NameSpaceRequestParamData.jclinit; $jsf_NameSpaceRequestParamData__DOCUMENT }

    method initFields_NameSpaceRequestParamData() {
        self;
    }
    method jinit_NameSpaceRequestParamData_0() {
        self.jinit_Object_0();
        self.initFields_NameSpaceRequestParamData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', org::allbinary::logic::communication::http::request::NameSpaceRequestParamData);


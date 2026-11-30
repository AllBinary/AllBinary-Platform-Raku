# Generated Code Do Not Modify
# package org.allbinary.logic.control.search
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::context::AbContext;
my $jci_SearchRequest;

class org::allbinary::logic::control::search::SearchRequest is org::allbinary::business::context::AbContext {
    has $.jf_xslFile is rw = Any;
    has $.jf_pageName is rw = Any;
    has $.jf_contentType is rw = Any;
    has $.jf_searchParams is rw = Any;
    has $.jf_storeFront is rw = Any;

    submethod TWEAK() { $jci_SearchRequest or org::allbinary::logic::control::search::SearchRequest.jclinit; }

    method jclinit() {
        return if $jci_SearchRequest;
        $jci_SearchRequest = True;
        org::allbinary::business::context::AbContext.jclinit;
    }

    method initFields_SearchRequest() {
        self;
    }
    method jinit_SearchRequest_6($storeFront is copy, $searchParams is copy, $xslFile is copy, $contentType is copy, $propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_AbContext_2($propertiesHashMap, $pageContext);
        self.initFields_SearchRequest();
        $!jf_storeFront = $storeFront;
        $!jf_searchParams = $searchParams;
        $!jf_xslFile = $xslFile;
        $!jf_pageName = $!jf_pageName;
        $!jf_contentType = $contentType;
        self;
    }
    method setStoreFront_1($storeFront is copy) {
        $!jf_storeFront = $storeFront;
    }
    method setParams_1($searchParams is copy) {
        $!jf_searchParams = $searchParams;
    }
    method setXslFile_1($value is copy) {
        $!jf_xslFile = $value;
    }
    method setFileBaseName_1($value is copy) {
        $!jf_pageName = $value;
    }
    method setContentType_1($value is copy) {
        $!jf_contentType = $value;
    }
    method getStoreFront_0() {
        return $!jf_storeFront;
    }
    method getParams_0() {
        return $!jf_searchParams;
    }
    method getXslFile_0() {
        return $!jf_xslFile;
    }
    method getFileBaseName_0() {
        return $!jf_pageName;
    }
    method getContentType_0() {
        return $!jf_contentType;
    }
    method getFileBaseNameNode_1($document is copy) {
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::control::search::SearchData').jsget_FILENAME, self.getFileBaseName_0());
    }
}


JR.register('org::allbinary::logic::control::search::SearchRequest', org::allbinary::logic::control::search::SearchRequest);


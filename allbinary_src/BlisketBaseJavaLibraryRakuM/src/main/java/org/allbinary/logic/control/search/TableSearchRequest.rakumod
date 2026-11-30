# Generated Code Do Not Modify
# package org.allbinary.logic.control.search
use v6.d;
need JR;
need java::lang::Object;
my $jci_TableSearchRequest;

class org::allbinary::logic::control::search::TableSearchRequest is java::lang::Object {
    has $.jf_xslFile is rw = Any;
    has $.jf_pageName is rw = Any;
    has $.jf_contentType is rw = Any;
    has $.jf_keywords is rw = Any;
    has $.jf_searchParams is rw = Any;

    submethod TWEAK() { $jci_TableSearchRequest or org::allbinary::logic::control::search::TableSearchRequest.jclinit; }

    method jclinit() {
        return if $jci_TableSearchRequest;
        $jci_TableSearchRequest = True;
    }

    method initFields_TableSearchRequest() {
        self;
    }
    method jinit_TableSearchRequest_4($keywords is copy, $searchParams is copy, $xslFile is copy, $contentType is copy) {
        self.jinit_Object_0();
        self.initFields_TableSearchRequest();
        $!jf_keywords = $keywords;
        $!jf_searchParams = $searchParams;
        $!jf_xslFile = $xslFile;
        $!jf_pageName = $!jf_pageName;
        $!jf_contentType = $contentType;
        self;
    }
    method setKeywords_1($value is copy) {
        $!jf_keywords = $value;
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
    method getKeywords_0() {
        return $!jf_keywords;
    }
    method getParams_0() {
        return $!jf_searchParams;
    }
    method getXslFile_0() {
        my $path = (JR.s((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH))) ~ JR.s($!jf_xslFile));
        return $path;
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


JR.register('org::allbinary::logic::control::search::TableSearchRequest', org::allbinary::logic::control::search::TableSearchRequest);


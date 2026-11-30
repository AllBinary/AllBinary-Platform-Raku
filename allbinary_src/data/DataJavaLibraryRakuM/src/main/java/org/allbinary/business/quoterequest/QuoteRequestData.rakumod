# Generated Code Do Not Modify
# package org.allbinary.business.quoterequest
use v6.d;
need JR;
need java::lang::Object;
my $jci_QuoteRequestData;
my $jsf_QuoteRequestData__instance = Any;

class org::allbinary::business::quoterequest::QuoteRequestData is java::lang::Object {
    has $.jf_ID is rw = Any;
    has $.jf_PROJECT_INFO is rw = Any;
    has $.jf_CUSTOMER_COMMENTS is rw = Any;
    has $.jf_BUDGET is rw = Any;
    has $.jf_TIMEFRAME is rw = Any;
    has $.jf_COMMENTS is rw = Any;

    submethod TWEAK() { $jci_QuoteRequestData or org::allbinary::business::quoterequest::QuoteRequestData.jclinit; }

    method jclinit() {
        return if $jci_QuoteRequestData;
        $jci_QuoteRequestData = True;
        $jsf_QuoteRequestData__instance = JR.c('org::allbinary::business::quoterequest::QuoteRequestData').new.jinit_QuoteRequestData_0();
    }
    method jsget_instance() is rw { $jci_QuoteRequestData or org::allbinary::business::quoterequest::QuoteRequestData.jclinit; $jsf_QuoteRequestData__instance }

    method initFields_QuoteRequestData() {
        $!jf_ID = 'QUOTEREQUEST_ID';
        $!jf_PROJECT_INFO = 'QUOTEREQUEST_PROJECT_INFO';
        $!jf_CUSTOMER_COMMENTS = 'QUOTEREQUEST_CUSTOMER_COMMENTS';
        $!jf_BUDGET = 'QUOTEREQUEST_BUDGET';
        $!jf_TIMEFRAME = 'QUOTEREQUEST_TIMEFRAME';
        $!jf_COMMENTS = 'QUOTEREQUEST_COMMENTS';
        self;
    }
    method getInstance_0() {
        $jci_QuoteRequestData or org::allbinary::business::quoterequest::QuoteRequestData.jclinit;
        return $jsf_QuoteRequestData__instance;
    }
    method jinit_QuoteRequestData_0() {
        self.jinit_Object_0();
        self.initFields_QuoteRequestData();
        self;
    }
}


JR.register('org::allbinary::business::quoterequest::QuoteRequestData', org::allbinary::business::quoterequest::QuoteRequestData);


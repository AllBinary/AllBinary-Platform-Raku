# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
my $jci_UrlGlobalsData;
my $jsf_UrlGlobalsData__NAME = 'URLGLOBALS_NAME';
my $jsf_UrlGlobalsData__WEBAPPPATH = 'URLGLOBALS_WEBAPPPATH';
my $jsf_UrlGlobalsData__TESTINGMODE = 'URLGLOBALS_TESTINGMODE';
my $jsf_UrlGlobalsData__TESTINGHTMLPATH = 'URLGLOBALS_TESTINGHTMLPATH';
my $jsf_UrlGlobalsData__MAINPATH = 'URLGLOBALS_MAINPATH';

class org::allbinary::globals::UrlGlobalsData is java::lang::Object {

    submethod TWEAK() { $jci_UrlGlobalsData or org::allbinary::globals::UrlGlobalsData.jclinit; }

    method jclinit() {
        return if $jci_UrlGlobalsData;
        $jci_UrlGlobalsData = True;
    }
    method jsget_NAME() is rw { $jci_UrlGlobalsData or org::allbinary::globals::UrlGlobalsData.jclinit; $jsf_UrlGlobalsData__NAME }
    method jsget_WEBAPPPATH() is rw { $jci_UrlGlobalsData or org::allbinary::globals::UrlGlobalsData.jclinit; $jsf_UrlGlobalsData__WEBAPPPATH }
    method jsget_TESTINGMODE() is rw { $jci_UrlGlobalsData or org::allbinary::globals::UrlGlobalsData.jclinit; $jsf_UrlGlobalsData__TESTINGMODE }
    method jsget_TESTINGHTMLPATH() is rw { $jci_UrlGlobalsData or org::allbinary::globals::UrlGlobalsData.jclinit; $jsf_UrlGlobalsData__TESTINGHTMLPATH }
    method jsget_MAINPATH() is rw { $jci_UrlGlobalsData or org::allbinary::globals::UrlGlobalsData.jclinit; $jsf_UrlGlobalsData__MAINPATH }

    method initFields_UrlGlobalsData() {
        self;
    }
    method jinit_UrlGlobalsData_0() {
        self.jinit_Object_0();
        self.initFields_UrlGlobalsData();
        self;
    }
}


JR.register('org::allbinary::globals::UrlGlobalsData', org::allbinary::globals::UrlGlobalsData);


# Generated Code Do Not Modify
# package org.allbinary.business.error
use v6.d;
need JR;
need java::lang::Object;
my $jci_ErrorData;
my $jsf_ErrorData__instance = Any;

class org::allbinary::business::error::ErrorData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_TEXT is rw = Any;

    submethod TWEAK() { $jci_ErrorData or org::allbinary::business::error::ErrorData.jclinit; }

    method jclinit() {
        return if $jci_ErrorData;
        $jci_ErrorData = True;
        $jsf_ErrorData__instance = JR.c('org::allbinary::business::error::ErrorData').new.jinit_ErrorData_0();
    }
    method jsget_instance() is rw { $jci_ErrorData or org::allbinary::business::error::ErrorData.jclinit; $jsf_ErrorData__instance }

    method initFields_ErrorData() {
        $!jf_NAME = 'ERROR_NAME';
        $!jf_TEXT = 'ERROR_TEXT';
        self;
    }
    method getInstance_0() {
        $jci_ErrorData or org::allbinary::business::error::ErrorData.jclinit;
        return $jsf_ErrorData__instance;
    }
    method jinit_ErrorData_0() {
        self.jinit_Object_0();
        self.initFields_ErrorData();
        self;
    }
}


JR.register('org::allbinary::business::error::ErrorData', org::allbinary::business::error::ErrorData);


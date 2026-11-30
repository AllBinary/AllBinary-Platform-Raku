# Generated Code Do Not Modify
# package org.allbinary.business.page
use v6.d;
need JR;
need java::lang::Object;
my $jci_PageData;
my $jsf_PageData__instance = Any;

class org::allbinary::business::page::PageData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_PageData or org::allbinary::business::page::PageData.jclinit; }

    method jclinit() {
        return if $jci_PageData;
        $jci_PageData = True;
        $jsf_PageData__instance = JR.c('org::allbinary::business::page::PageData').new.jinit_PageData_0();
    }
    method jsget_instance() is rw { $jci_PageData or org::allbinary::business::page::PageData.jclinit; $jsf_PageData__instance }

    method initFields_PageData() {
        $!jf_NAME = 'PAGE_NAME';
        self;
    }
    method getInstance_0() {
        $jci_PageData or org::allbinary::business::page::PageData.jclinit;
        return $jsf_PageData__instance;
    }
    method jinit_PageData_0() {
        self.jinit_Object_0();
        self.initFields_PageData();
        self;
    }
}


JR.register('org::allbinary::business::page::PageData', org::allbinary::business::page::PageData);


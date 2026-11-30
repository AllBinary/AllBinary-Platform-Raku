# Generated Code Do Not Modify
# package org.allbinary.business.forward
use v6.d;
need JR;
need java::lang::Object;
my $jci_ForwardData;
my $jsf_ForwardData__instance = Any;

class org::allbinary::business::forward::ForwardData is java::lang::Object {
    has $.jf_PAGE is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_VALUE is rw = Any;

    submethod TWEAK() { $jci_ForwardData or org::allbinary::business::forward::ForwardData.jclinit; }

    method jclinit() {
        return if $jci_ForwardData;
        $jci_ForwardData = True;
        $jsf_ForwardData__instance = JR.c('org::allbinary::business::forward::ForwardData').new.jinit_ForwardData_0();
    }
    method jsget_instance() is rw { $jci_ForwardData or org::allbinary::business::forward::ForwardData.jclinit; $jsf_ForwardData__instance }

    method initFields_ForwardData() {
        $!jf_PAGE = 'FORWARD_PAGE';
        $!jf_NAME = 'FORWARD_NAME';
        $!jf_VALUE = 'FORWARD_VALUE';
        self;
    }
    method jinit_ForwardData_0() {
        self.jinit_Object_0();
        self.initFields_ForwardData();
        self;
    }
    method getInstance_0() {
        $jci_ForwardData or org::allbinary::business::forward::ForwardData.jclinit;
        return $jsf_ForwardData__instance;
    }
}


JR.register('org::allbinary::business::forward::ForwardData', org::allbinary::business::forward::ForwardData);


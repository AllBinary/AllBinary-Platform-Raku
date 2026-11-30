# Generated Code Do Not Modify
# package org.allbinary.business.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_TimeData;
my $jsf_TimeData__instance = Any;

class org::allbinary::business::time::TimeData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_START is rw = Any;
    has $.jf_END is rw = Any;

    submethod TWEAK() { $jci_TimeData or org::allbinary::business::time::TimeData.jclinit; }

    method jclinit() {
        return if $jci_TimeData;
        $jci_TimeData = True;
        $jsf_TimeData__instance = JR.c('org::allbinary::business::time::TimeData').new.jinit_TimeData_0();
    }
    method jsget_instance() is rw { $jci_TimeData or org::allbinary::business::time::TimeData.jclinit; $jsf_TimeData__instance }

    method initFields_TimeData() {
        $!jf_NAME = 'TIME_NAME';
        $!jf_START = 'TIME_START';
        $!jf_END = 'TIME_END';
        self;
    }
    method getInstance_0() {
        $jci_TimeData or org::allbinary::business::time::TimeData.jclinit;
        return $jsf_TimeData__instance;
    }
    method jinit_TimeData_0() {
        self.jinit_Object_0();
        self.initFields_TimeData();
        self;
    }
}


JR.register('org::allbinary::business::time::TimeData', org::allbinary::business::time::TimeData);


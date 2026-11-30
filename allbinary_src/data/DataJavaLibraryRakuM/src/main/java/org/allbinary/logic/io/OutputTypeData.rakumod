# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_OutputTypeData;
my $jsf_OutputTypeData__instance = Any;

class org::allbinary::logic::io::OutputTypeData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_OutputTypeData or org::allbinary::logic::io::OutputTypeData.jclinit; }

    method jclinit() {
        return if $jci_OutputTypeData;
        $jci_OutputTypeData = True;
        $jsf_OutputTypeData__instance = JR.c('org::allbinary::logic::io::OutputTypeData').new.jinit_OutputTypeData_0();
    }
    method jsget_instance() is rw { $jci_OutputTypeData or org::allbinary::logic::io::OutputTypeData.jclinit; $jsf_OutputTypeData__instance }

    method initFields_OutputTypeData() {
        $!jf_NAME = 'OUTPUT_TYPE_NAME';
        self;
    }
    method jinit_OutputTypeData_0() {
        self.jinit_Object_0();
        self.initFields_OutputTypeData();
        self;
    }
    method getInstance_0() {
        $jci_OutputTypeData or org::allbinary::logic::io::OutputTypeData.jclinit;
        return $jsf_OutputTypeData__instance;
    }
}


JR.register('org::allbinary::logic::io::OutputTypeData', org::allbinary::logic::io::OutputTypeData);


# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputTypeData;
my $jsf_InputTypeData__instance = Any;

class org::allbinary::logic::io::InputTypeData is java::lang::Object {
    has $.jf_NAME is rw = Any;

    submethod TWEAK() { $jci_InputTypeData or org::allbinary::logic::io::InputTypeData.jclinit; }

    method jclinit() {
        return if $jci_InputTypeData;
        $jci_InputTypeData = True;
        $jsf_InputTypeData__instance = JR.c('org::allbinary::logic::io::InputTypeData').new.jinit_InputTypeData_0();
    }
    method jsget_instance() is rw { $jci_InputTypeData or org::allbinary::logic::io::InputTypeData.jclinit; $jsf_InputTypeData__instance }

    method initFields_InputTypeData() {
        $!jf_NAME = 'INPUT_TYPE_NAME';
        self;
    }
    method getInstance_0() {
        $jci_InputTypeData or org::allbinary::logic::io::InputTypeData.jclinit;
        return $jsf_InputTypeData__instance;
    }
    method jinit_InputTypeData_0() {
        self.jinit_Object_0();
        self.initFields_InputTypeData();
        self;
    }
}


JR.register('org::allbinary::logic::io::InputTypeData', org::allbinary::logic::io::InputTypeData);


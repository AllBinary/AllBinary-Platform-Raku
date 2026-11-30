# Generated Code Do Not Modify
# package org.allbinary.logic.java.number
use v6.d;
need JR;
need java::lang::Object;
my $jci_LongData;
my $jsf_LongData__MAX_LONG_LENGTH = 0;

class org::allbinary::logic::java::number::LongData is java::lang::Object {

    submethod TWEAK() { $jci_LongData or org::allbinary::logic::java::number::LongData.jclinit; }

    method jclinit() {
        return if $jci_LongData;
        $jci_LongData = True;
        $jsf_LongData__MAX_LONG_LENGTH = JR.c('java::lang::Long').jsget_MAX_VALUE.toString_0().length_0();
    }
    method jsget_MAX_LONG_LENGTH() is rw { $jci_LongData or org::allbinary::logic::java::number::LongData.jclinit; $jsf_LongData__MAX_LONG_LENGTH }

    method initFields_LongData() {
        self;
    }
    method jinit_LongData_0() {
        self.jinit_Object_0();
        self.initFields_LongData();
        self;
    }
}


JR.register('org::allbinary::logic::java::number::LongData', org::allbinary::logic::java::number::LongData);


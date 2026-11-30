# Generated Code Do Not Modify
# package org.allbinary.business
use v6.d;
need JR;
need java::lang::Object;
my $jci_DynamicObjectData;
my $jsf_DynamicObjectData__NAME = 'DYNAMICCOMPONENT_NAME';

class org::allbinary::business::DynamicObjectData is java::lang::Object {

    submethod TWEAK() { $jci_DynamicObjectData or org::allbinary::business::DynamicObjectData.jclinit; }

    method jclinit() {
        return if $jci_DynamicObjectData;
        $jci_DynamicObjectData = True;
    }
    method jsget_NAME() is rw { $jci_DynamicObjectData or org::allbinary::business::DynamicObjectData.jclinit; $jsf_DynamicObjectData__NAME }

    method initFields_DynamicObjectData() {
        self;
    }
    method jinit_DynamicObjectData_0() {
        self.jinit_Object_0();
        self.initFields_DynamicObjectData();
        self;
    }
}


JR.register('org::allbinary::business::DynamicObjectData', org::allbinary::business::DynamicObjectData);


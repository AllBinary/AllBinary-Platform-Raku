# Generated Code Do Not Modify
# package org.allbinary.business.user.group
use v6.d;
need JR;
need java::lang::Object;
my $jci_GroupData;
my $jsf_GroupData__NAME = 'GROUP_NAME';

class org::allbinary::business::user::group::GroupData is java::lang::Object {

    submethod TWEAK() { $jci_GroupData or org::allbinary::business::user::group::GroupData.jclinit; }

    method jclinit() {
        return if $jci_GroupData;
        $jci_GroupData = True;
    }
    method jsget_NAME() is rw { $jci_GroupData or org::allbinary::business::user::group::GroupData.jclinit; $jsf_GroupData__NAME }

    method initFields_GroupData() {
        self;
    }
    method jinit_GroupData_0() {
        self.jinit_Object_0();
        self.initFields_GroupData();
        self;
    }
}


JR.register('org::allbinary::business::user::group::GroupData', org::allbinary::business::user::group::GroupData);


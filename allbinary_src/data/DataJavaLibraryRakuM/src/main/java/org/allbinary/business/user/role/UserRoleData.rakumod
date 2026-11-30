# Generated Code Do Not Modify
# package org.allbinary.business.user.role
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserRoleData;
my $jsf_UserRoleData__NAME = 'ROLE';

class org::allbinary::business::user::role::UserRoleData is java::lang::Object {

    submethod TWEAK() { $jci_UserRoleData or org::allbinary::business::user::role::UserRoleData.jclinit; }

    method jclinit() {
        return if $jci_UserRoleData;
        $jci_UserRoleData = True;
    }
    method jsget_NAME() is rw { $jci_UserRoleData or org::allbinary::business::user::role::UserRoleData.jclinit; $jsf_UserRoleData__NAME }

    method initFields_UserRoleData() {
        self;
    }
    method jinit_UserRoleData_0() {
        self.jinit_Object_0();
        self.initFields_UserRoleData();
        self;
    }
}


JR.register('org::allbinary::business::user::role::UserRoleData', org::allbinary::business::user::role::UserRoleData);


# Generated Code Do Not Modify
# package org.allbinary.business.user.role
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicUserRoleData;
my $jsf_BasicUserRoleData__NAME = 'BASIC_USER_ROLE_NAME';

class org::allbinary::business::user::role::BasicUserRoleData is java::lang::Object {

    submethod TWEAK() { $jci_BasicUserRoleData or org::allbinary::business::user::role::BasicUserRoleData.jclinit; }

    method jclinit() {
        return if $jci_BasicUserRoleData;
        $jci_BasicUserRoleData = True;
    }
    method jsget_NAME() is rw { $jci_BasicUserRoleData or org::allbinary::business::user::role::BasicUserRoleData.jclinit; $jsf_BasicUserRoleData__NAME }

    method initFields_BasicUserRoleData() {
        self;
    }
    method jinit_BasicUserRoleData_0() {
        self.jinit_Object_0();
        self.initFields_BasicUserRoleData();
        self;
    }
}


JR.register('org::allbinary::business::user::role::BasicUserRoleData', org::allbinary::business::user::role::BasicUserRoleData);


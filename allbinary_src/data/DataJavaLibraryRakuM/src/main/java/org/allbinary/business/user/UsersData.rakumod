# Generated Code Do Not Modify
# package org.allbinary.business.user
use v6.d;
need JR;
need java::lang::Object;
my $jci_UsersData;
my $jsf_UsersData__NAME = 'USERS_NAME';

class org::allbinary::business::user::UsersData is java::lang::Object {

    submethod TWEAK() { $jci_UsersData or org::allbinary::business::user::UsersData.jclinit; }

    method jclinit() {
        return if $jci_UsersData;
        $jci_UsersData = True;
    }
    method jsget_NAME() is rw { $jci_UsersData or org::allbinary::business::user::UsersData.jclinit; $jsf_UsersData__NAME }

    method initFields_UsersData() {
        self;
    }
    method jinit_UsersData_0() {
        self.jinit_Object_0();
        self.initFields_UsersData();
        self;
    }
}


JR.register('org::allbinary::business::user::UsersData', org::allbinary::business::user::UsersData);


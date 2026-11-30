# Generated Code Do Not Modify
# package org.allbinary.business.user.role
use v6.d;
need JR;
need java::lang::Object;
need java::io::Serializable;
my $jci_UserRole;

class org::allbinary::business::user::role::UserRole is java::lang::Object does java::io::Serializable {
    has $.jf_basicUserRole is rw = Any;
    has $.jf_userFactoryInterface is rw = Any;

    submethod TWEAK() { $jci_UserRole or org::allbinary::business::user::role::UserRole.jclinit; }

    method jclinit() {
        return if $jci_UserRole;
        $jci_UserRole = True;
    }

    method initFields_UserRole() {
        self;
    }
    method jinit_UserRole_2($aBasicUserRole is copy, $aUserFactoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_UserRole();
        $!jf_basicUserRole = $aBasicUserRole;
        $!jf_userFactoryInterface = $aUserFactoryInterface;
        self;
    }
    method toString_0() {
        return $!jf_basicUserRole.toString_0();
    }
    method getBasicUserRole_0() {
        return $!jf_basicUserRole;
    }
    method getUserFactory_0() {
        return $!jf_userFactoryInterface;
    }
    method getSessionTimeout_0() {
        return $!jf_basicUserRole.getSessionTimeout_0();
    }
    method getSessionInactivityTimeout_0() {
        return $!jf_basicUserRole.getSessionInactivityTimeout_0();
    }
}


JR.register('org::allbinary::business::user::role::UserRole', org::allbinary::business::user::role::UserRole);


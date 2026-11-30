# Generated Code Do Not Modify
# package org.allbinary.business.user.role
use v6.d;
need JR;
need java::lang::Object;
need java::io::Serializable;
my $jci_BasicUserRole;

class org::allbinary::business::user::role::BasicUserRole is java::lang::Object does java::io::Serializable {
    has $.jf_m_int_RoleId is rw = 0;
    has $.jf_role is rw = Any;
    has $.jf_displayValue is rw = Any;
    has $.jf_sessionTimeout is rw = 0;
    has $.jf_sessionInactivityTimeout is rw = 0;

    submethod TWEAK() { $jci_BasicUserRole or org::allbinary::business::user::role::BasicUserRole.jclinit; }

    method jclinit() {
        return if $jci_BasicUserRole;
        $jci_BasicUserRole = True;
    }

    method initFields_BasicUserRole() {
        self;
    }
    method jinit_BasicUserRole_4($aRole is copy, $a_int_RoleId is copy, $aSessionTimeout is copy, $aSessionInactivityTimeout is copy) {
        self.jinit_BasicUserRole_5($aRole, $aRole, $a_int_RoleId, $aSessionTimeout, $aSessionInactivityTimeout);
        self;
    }
    method jinit_BasicUserRole_5($aRole is copy, $aDisplayValue is copy, $a_int_RoleId is copy, $aSessionTimeout is copy, $aSessionInactivityTimeout is copy) {
        self.jinit_Object_0();
        self.initFields_BasicUserRole();
        $!jf_m_int_RoleId = $a_int_RoleId;
        $!jf_role = $aRole;
        $!jf_displayValue = $aDisplayValue;
        $!jf_sessionTimeout = $aSessionTimeout;
        $!jf_sessionInactivityTimeout = $aSessionInactivityTimeout;
        JR.c('org::allbinary::business::user::role::BasicUserRoles').getInstance_0().jf_roleVector.add_1(self);
        self;
    }
    method getRoleId_0() {
        return $!jf_m_int_RoleId;
    }
    method getRole_0() {
        return $!jf_role;
    }
    method getSessionTimeout_0() {
        return $!jf_sessionTimeout;
    }
    method getSessionInactivityTimeout_0() {
        return $!jf_sessionInactivityTimeout;
    }
    method equals_1($basicUserRole is copy) {
        if ((self.getRoleId_0() == $basicUserRole.getRoleId_0())) {
            return True;
        }
        return False;
    }
    method toString_0() {
        return self.getRole_0();
    }
}


JR.register('org::allbinary::business::user::role::BasicUserRole', org::allbinary::business::user::role::BasicUserRole);


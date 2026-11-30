# Generated Code Do Not Modify
# package org.allbinary.business.user.role
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicUserRoles;
my $jsf_BasicUserRoles__instance = Any;

class org::allbinary::business::user::role::BasicUserRoles is java::lang::Object {
    has $.jf_roleVector is rw = Any;

    submethod TWEAK() { $jci_BasicUserRoles or org::allbinary::business::user::role::BasicUserRoles.jclinit; }

    method jclinit() {
        return if $jci_BasicUserRoles;
        $jci_BasicUserRoles = True;
        $jsf_BasicUserRoles__instance = JR.c('org::allbinary::business::user::role::BasicUserRoles').new.jinit_BasicUserRoles_0();
    }
    method jsget_instance() is rw { $jci_BasicUserRoles or org::allbinary::business::user::role::BasicUserRoles.jclinit; $jsf_BasicUserRoles__instance }

    method initFields_BasicUserRoles() {
        $!jf_roleVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_BasicUserRoles_0() {
        self.jinit_Object_0();
        self.initFields_BasicUserRoles();
        self;
    }
    method getInstance_0() {
        $jci_BasicUserRoles or org::allbinary::business::user::role::BasicUserRoles.jclinit;
        return $jsf_BasicUserRoles__instance;
    }
    method getRole_1($role is copy) {
        my $roleVector = self.getAll_0();
        my $size = $roleVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $userRole = $roleVector.get_1($index);
            if (($role.compareTo_1($userRole.toString_0()) == 0)) {
                return $userRole;
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Unable to get role - Unknown Role'));
    }
    method getAll_0() {
        return $!jf_roleVector;
    }
}


JR.register('org::allbinary::business::user::role::BasicUserRoles', org::allbinary::business::user::role::BasicUserRoles);


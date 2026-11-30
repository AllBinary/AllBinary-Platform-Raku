# Generated Code Do Not Modify
# package org.allbinary.business.user.role
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::role::UserRole;
my $jci_UserRoleB;
my $jsf_UserRoleB__roleVector = Any;

class org::allbinary::business::user::role::UserRoleB is org::allbinary::business::user::role::UserRole {

    submethod TWEAK() { $jci_UserRoleB or org::allbinary::business::user::role::UserRoleB.jclinit; }

    method jclinit() {
        return if $jci_UserRoleB;
        $jci_UserRoleB = True;
        org::allbinary::business::user::role::UserRole.jclinit;
        $jsf_UserRoleB__roleVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method jsget_roleVector() is rw { $jci_UserRoleB or org::allbinary::business::user::role::UserRoleB.jclinit; $jsf_UserRoleB__roleVector }

    method initFields_UserRoleB() {
        self;
    }
    method jinit_UserRoleB_2($aBasicUserRole is copy, $aUserFactoryInterface is copy) {
        self.jinit_UserRole_2($aBasicUserRole, $aUserFactoryInterface);
        self.initFields_UserRoleB();
        $jsf_UserRoleB__roleVector.add_1(self);
        self;
    }
    method getRole_1($role is copy) {
        $jci_UserRoleB or org::allbinary::business::user::role::UserRoleB.jclinit;
        JR.c('org::allbinary::business::user::role::UserRoleFactory').getInstance_0();
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($role))) {
            my $roleVector = JR.c('org::allbinary::business::user::role::UserRoleB').getAll_0();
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
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Unable to get role - Unknown Role = ') ~ JR.s($role))));
    }
    method getAll_0() {
        $jci_UserRoleB or org::allbinary::business::user::role::UserRoleB.jclinit;
        JR.c('org::allbinary::business::user::role::UserRoleFactory').getInstance_0();
        return $jsf_UserRoleB__roleVector;
    }
}


JR.register('org::allbinary::business::user::role::UserRoleB', org::allbinary::business::user::role::UserRoleB);


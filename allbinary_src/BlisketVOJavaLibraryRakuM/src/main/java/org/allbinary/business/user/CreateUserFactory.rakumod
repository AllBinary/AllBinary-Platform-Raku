# Generated Code Do Not Modify
# package org.allbinary.business.user
use v6.d;
need JR;
need java::lang::Object;
my $jci_CreateUserFactory;

class org::allbinary::business::user::CreateUserFactory is java::lang::Object {

    submethod TWEAK() { $jci_CreateUserFactory or org::allbinary::business::user::CreateUserFactory.jclinit; }

    method jclinit() {
        return if $jci_CreateUserFactory;
        $jci_CreateUserFactory = True;
    }

    method initFields_CreateUserFactory() {
        self;
    }
    method jinit_CreateUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_CreateUserFactory();
        self;
    }
    method getInstance_1($hashMap is copy) {
        $jci_CreateUserFactory or org::allbinary::business::user::CreateUserFactory.jclinit;
        if ((($hashMap).defined)) {
            my $roleString = $hashMap.get_1(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0());
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($roleString))) {
                my $role = JR.c('org::allbinary::business::user::role::UserRoleB').getRole_1($roleString);
                return $role.getUserFactory_0().getInstance_1($hashMap);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Role Specified'));
            }
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Null HashMap'));
        }
    }
}


JR.register('org::allbinary::business::user::CreateUserFactory', org::allbinary::business::user::CreateUserFactory);


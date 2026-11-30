# Generated Code Do Not Modify
# package org.allbinary.business.user.role
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreRoleFactory;
my $jsf_StoreRoleFactory__instance = Any;

class org::allbinary::business::user::role::StoreRoleFactory is java::lang::Object {
    has $.jf_roles is rw = Any;
    has $.jf_subscriberRoles is rw = Any;
    has $.jf_wholesaleRoles is rw = Any;

    submethod TWEAK() { $jci_StoreRoleFactory or org::allbinary::business::user::role::StoreRoleFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreRoleFactory;
        $jci_StoreRoleFactory = True;
        $jsf_StoreRoleFactory__instance = JR.c('org::allbinary::business::user::role::StoreRoleFactory').new.jinit_StoreRoleFactory_0();
    }
    method jsget_instance() is rw { $jci_StoreRoleFactory or org::allbinary::business::user::role::StoreRoleFactory.jclinit; $jsf_StoreRoleFactory__instance }

    method initFields_StoreRoleFactory() {
        $!jf_roles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_subscriberRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_wholesaleRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_StoreRoleFactory or org::allbinary::business::user::role::StoreRoleFactory.jclinit;
        return $jsf_StoreRoleFactory__instance;
    }
    method jinit_StoreRoleFactory_0() {
        self.jinit_Object_0();
        self.initFields_StoreRoleFactory();
        my $basicUserRoleFactory = JR.c('org::allbinary::business::user::role::BasicUserRoleFactory').getInstance_0();
        $!jf_roles.add_1($basicUserRoleFactory.jf_CUSTOMER);
        $!jf_roles.add_1($basicUserRoleFactory.jf_SUBSCRIBERCUSTOMER);
        $!jf_roles.add_1($basicUserRoleFactory.jf_WHOLESALECUSTOMER);
        $!jf_subscriberRoles.add_1($basicUserRoleFactory.jf_SUBSCRIBERCUSTOMER);
        $!jf_wholesaleRoles.add_1($basicUserRoleFactory.jf_WHOLESALECUSTOMER);
        self;
    }
    method getRoles_0() {
        return $!jf_roles;
    }
    method getSubscriberRoles_0() {
        return $!jf_subscriberRoles;
    }
    method getWholesaleRoles_0() {
        return $!jf_wholesaleRoles;
    }
}


JR.register('org::allbinary::business::user::role::StoreRoleFactory', org::allbinary::business::user::role::StoreRoleFactory);


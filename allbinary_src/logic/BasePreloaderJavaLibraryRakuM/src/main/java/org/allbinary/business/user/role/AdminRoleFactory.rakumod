# Generated Code Do Not Modify
# package org.allbinary.business.user.role
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdminRoleFactory;
my $jsf_AdminRoleFactory__instance = Any;

class org::allbinary::business::user::role::AdminRoleFactory is java::lang::Object {
    has $.jf_adminRoles is rw = Any;
    has $.jf_storeAdminRoles is rw = Any;
    has $.jf_storeManagementRoles is rw = Any;
    has $.jf_productManagementRoles is rw = Any;
    has $.jf_reviewManagementRoles is rw = Any;
    has $.jf_customerManagementRoles is rw = Any;
    has $.jf_workflowManagementRoles is rw = Any;
    has $.jf_orderManagementRoles is rw = Any;
    has $.jf_adjusterManagementRoles is rw = Any;
    has $.jf_shippingManagementRoles is rw = Any;
    has $.jf_webManagementRoles is rw = Any;

    submethod TWEAK() { $jci_AdminRoleFactory or org::allbinary::business::user::role::AdminRoleFactory.jclinit; }

    method jclinit() {
        return if $jci_AdminRoleFactory;
        $jci_AdminRoleFactory = True;
        $jsf_AdminRoleFactory__instance = JR.c('org::allbinary::business::user::role::AdminRoleFactory').new.jinit_AdminRoleFactory_0();
    }
    method jsget_instance() is rw { $jci_AdminRoleFactory or org::allbinary::business::user::role::AdminRoleFactory.jclinit; $jsf_AdminRoleFactory__instance }

    method initFields_AdminRoleFactory() {
        $!jf_adminRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_storeAdminRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_storeManagementRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_productManagementRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_reviewManagementRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_customerManagementRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_workflowManagementRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_orderManagementRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_adjusterManagementRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_shippingManagementRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_webManagementRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_AdminRoleFactory or org::allbinary::business::user::role::AdminRoleFactory.jclinit;
        return $jsf_AdminRoleFactory__instance;
    }
    method jinit_AdminRoleFactory_0() {
        self.jinit_Object_0();
        self.initFields_AdminRoleFactory();
        my $basicUserRoleFactory = JR.c('org::allbinary::business::user::role::BasicUserRoleFactory').getInstance_0();
        $!jf_adminRoles.add_1($basicUserRoleFactory.jf_ADMINISTRATOR);
        $!jf_storeAdminRoles.add_1($basicUserRoleFactory.jf_ADMINISTRATOR);
        $!jf_storeAdminRoles.add_1($basicUserRoleFactory.jf_STOREMANAGER);
        $!jf_storeManagementRoles.add_1($basicUserRoleFactory.jf_ADMINISTRATOR);
        $!jf_storeManagementRoles.add_1($basicUserRoleFactory.jf_STOREMANAGER);
        $!jf_storeManagementRoles.add_1($basicUserRoleFactory.jf_CUSTOMERMANAGER);
        $!jf_storeManagementRoles.add_1($basicUserRoleFactory.jf_ADJUSTER);
        $!jf_storeManagementRoles.add_1($basicUserRoleFactory.jf_PRODUCTMANAGER);
        $!jf_storeManagementRoles.add_1($basicUserRoleFactory.jf_REVIEWER);
        $!jf_storeManagementRoles.add_1($basicUserRoleFactory.jf_SHIPPING);
        $!jf_productManagementRoles.add_1($basicUserRoleFactory.jf_ADMINISTRATOR);
        $!jf_productManagementRoles.add_1($basicUserRoleFactory.jf_STOREMANAGER);
        $!jf_productManagementRoles.add_1($basicUserRoleFactory.jf_PRODUCTMANAGER);
        $!jf_reviewManagementRoles.add_1($basicUserRoleFactory.jf_ADMINISTRATOR);
        $!jf_reviewManagementRoles.add_1($basicUserRoleFactory.jf_STOREMANAGER);
        $!jf_reviewManagementRoles.add_1($basicUserRoleFactory.jf_REVIEWER);
        $!jf_customerManagementRoles.add_1($basicUserRoleFactory.jf_ADMINISTRATOR);
        $!jf_customerManagementRoles.add_1($basicUserRoleFactory.jf_STOREMANAGER);
        $!jf_customerManagementRoles.add_1($basicUserRoleFactory.jf_CUSTOMERMANAGER);
        $!jf_workflowManagementRoles.add_1($basicUserRoleFactory.jf_ADMINISTRATOR);
        $!jf_workflowManagementRoles.add_1($basicUserRoleFactory.jf_STOREMANAGER);
        $!jf_workflowManagementRoles.add_1($basicUserRoleFactory.jf_WORKFLOWEDITOR);
        $!jf_orderManagementRoles.add_1($basicUserRoleFactory.jf_ADMINISTRATOR);
        $!jf_orderManagementRoles.add_1($basicUserRoleFactory.jf_STOREMANAGER);
        $!jf_adjusterManagementRoles.add_1($basicUserRoleFactory.jf_ADMINISTRATOR);
        $!jf_adjusterManagementRoles.add_1($basicUserRoleFactory.jf_STOREMANAGER);
        $!jf_adjusterManagementRoles.add_1($basicUserRoleFactory.jf_ADJUSTER);
        $!jf_shippingManagementRoles.add_1($basicUserRoleFactory.jf_ADMINISTRATOR);
        $!jf_shippingManagementRoles.add_1($basicUserRoleFactory.jf_STOREMANAGER);
        $!jf_shippingManagementRoles.add_1($basicUserRoleFactory.jf_SHIPPING);
        $!jf_webManagementRoles.add_1($basicUserRoleFactory.jf_ADMINISTRATOR);
        $!jf_webManagementRoles.add_1($basicUserRoleFactory.jf_STOREMANAGER);
        $!jf_webManagementRoles.add_1($basicUserRoleFactory.jf_WEBMANAGER);
        $!jf_webManagementRoles.add_1($basicUserRoleFactory.jf_WORKFLOWEDITOR);
        $!jf_webManagementRoles.add_1($basicUserRoleFactory.jf_VIEWEDITOR);
        self;
    }
    method getProductManagementRoles_0() {
        return $!jf_productManagementRoles;
    }
    method getAdminRoles_0() {
        return $!jf_adminRoles;
    }
    method getStoreAdminRoles_0() {
        return $!jf_storeAdminRoles;
    }
    method getStoreManagementRoles_0() {
        return $!jf_storeManagementRoles;
    }
    method getReviewManagementRoles_0() {
        return $!jf_reviewManagementRoles;
    }
    method getCustomerManagementRoles_0() {
        return $!jf_customerManagementRoles;
    }
    method getWorkflowManagementRoles_0() {
        return $!jf_workflowManagementRoles;
    }
    method getWebManagementRoles_0() {
        return $!jf_webManagementRoles;
    }
    method getShippingManagementRoles_0() {
        return $!jf_shippingManagementRoles;
    }
    method getAdjusterManagementRoles_0() {
        return $!jf_adjusterManagementRoles;
    }
    method getOrderManagementRoles_0() {
        return $!jf_orderManagementRoles;
    }
}


JR.register('org::allbinary::business::user::role::AdminRoleFactory', org::allbinary::business::user::role::AdminRoleFactory);


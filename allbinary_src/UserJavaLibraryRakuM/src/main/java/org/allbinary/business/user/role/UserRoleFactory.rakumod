# Generated Code Do Not Modify
# package org.allbinary.business.user.role
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserRoleFactory;
my $jsf_UserRoleFactory__instance = Any;

class org::allbinary::business::user::role::UserRoleFactory is java::lang::Object {
    has $.jf_basicUserRoleFactory is rw = Any;
    has $.jf_INSTALLER is rw = Any;
    has $.jf_ADMINISTRATOR is rw = Any;
    has $.jf_CUSTOMER is rw = Any;
    has $.jf_SUBSCRIBERCUSTOMER is rw = Any;
    has $.jf_WHOLESALECUSTOMER is rw = Any;
    has $.jf_STOREMANAGER is rw = Any;
    has $.jf_PRODUCTMANAGER is rw = Any;
    has $.jf_CUSTOMERMANAGER is rw = Any;
    has $.jf_PAYMENTMANAGER is rw = Any;
    has $.jf_ORDERMANAGER is rw = Any;
    has $.jf_WEBMANAGER is rw = Any;
    has $.jf_REVIEWER is rw = Any;
    has $.jf_SHIPPING is rw = Any;
    has $.jf_ADJUSTER is rw = Any;
    has $.jf_WORKFLOWEDITOR is rw = Any;
    has $.jf_WIZARD is rw = Any;
    has $.jf_VIEWEDITOR is rw = Any;

    submethod TWEAK() { $jci_UserRoleFactory or org::allbinary::business::user::role::UserRoleFactory.jclinit; }

    method jclinit() {
        return if $jci_UserRoleFactory;
        $jci_UserRoleFactory = True;
        $jsf_UserRoleFactory__instance = JR.c('org::allbinary::business::user::role::UserRoleFactory').new.jinit_UserRoleFactory_0();
    }
    method jsget_instance() is rw { $jci_UserRoleFactory or org::allbinary::business::user::role::UserRoleFactory.jclinit; $jsf_UserRoleFactory__instance }

    method initFields_UserRoleFactory() {
        $!jf_basicUserRoleFactory = JR.c('org::allbinary::business::user::role::BasicUserRoleFactory').getInstance_0();
        $!jf_INSTALLER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_INSTALLER, Any);
        $!jf_ADMINISTRATOR = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_ADMINISTRATOR, JR.c('org::allbinary::business::user::modules::admin::AdminUserFactory').new.jinit_AdminUserFactory_0());
        $!jf_CUSTOMER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_CUSTOMER, JR.c('org::allbinary::business::user::modules::UserFactory').new.jinit_UserFactory_0());
        $!jf_SUBSCRIBERCUSTOMER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_SUBSCRIBERCUSTOMER, JR.c('org::allbinary::business::user::modules::customer::subscriber::SubscriberUserFactory').new.jinit_SubscriberUserFactory_0());
        $!jf_WHOLESALECUSTOMER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_WHOLESALECUSTOMER, JR.c('org::allbinary::business::user::modules::customer::wholesale::WholesaleUserFactory').new.jinit_WholesaleUserFactory_0());
        $!jf_STOREMANAGER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_STOREMANAGER, JR.c('org::allbinary::business::user::modules::admin::store::StoreAdminUserFactory').new.jinit_StoreAdminUserFactory_0());
        $!jf_PRODUCTMANAGER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_PRODUCTMANAGER, JR.c('org::allbinary::business::user::modules::admin::store::product::ProductStoreAdminUserFactory').new.jinit_ProductStoreAdminUserFactory_0());
        $!jf_CUSTOMERMANAGER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_CUSTOMERMANAGER, JR.c('org::allbinary::business::user::modules::admin::store::customer::CustomerStoreAdminUserFactory').new.jinit_CustomerStoreAdminUserFactory_0());
        $!jf_PAYMENTMANAGER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_PAYMENTMANAGER, JR.c('org::allbinary::business::user::modules::admin::store::payment::PaymentStoreAdminUserFactory').new.jinit_PaymentStoreAdminUserFactory_0());
        $!jf_ORDERMANAGER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_ORDERMANAGER, JR.c('org::allbinary::business::user::modules::admin::store::order::OrderStoreAdminUserFactory').new.jinit_OrderStoreAdminUserFactory_0());
        $!jf_WEBMANAGER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_WEBMANAGER, JR.c('org::allbinary::business::user::modules::admin::store::web::WebStoreAdminUserFactory').new.jinit_WebStoreAdminUserFactory_0());
        $!jf_REVIEWER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_REVIEWER, JR.c('org::allbinary::business::user::modules::admin::store::order::review::ReviewOrderStoreAdminUserFactory').new.jinit_ReviewOrderStoreAdminUserFactory_0());
        $!jf_SHIPPING = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_SHIPPING, JR.c('org::allbinary::business::user::modules::admin::store::order::ship::ShipOrderStoreAdminUserFactory').new.jinit_ShipOrderStoreAdminUserFactory_0());
        $!jf_ADJUSTER = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_ADJUSTER, JR.c('org::allbinary::business::user::modules::admin::store::order::adjust::AdjustOrderStoreAdminUserFactory').new.jinit_AdjustOrderStoreAdminUserFactory_0());
        $!jf_WORKFLOWEDITOR = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_WORKFLOWEDITOR, JR.c('org::allbinary::business::user::modules::admin::store::web::workflow::editor::WorkflowEditorWebStoreAdminUserFactory').new.jinit_WorkflowEditorWebStoreAdminUserFactory_0());
        $!jf_WIZARD = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_WIZARD, JR.c('org::allbinary::business::user::modules::admin::store::web::wizard::WizardWebStoreAdminUserFactory').new.jinit_WizardWebStoreAdminUserFactory_0());
        $!jf_VIEWEDITOR = JR.c('org::allbinary::business::user::role::UserRoleB').new.jinit_UserRoleB_2($!jf_basicUserRoleFactory.jf_VIEWEDITOR, JR.c('org::allbinary::business::user::modules::admin::store::web::view::editor::ViewEditorWebStoreAdminUserFactory').new.jinit_ViewEditorWebStoreAdminUserFactory_0());
        self;
    }

    method jinit_UserRoleFactory_0() {
        self.jinit_Object_0();
        self.initFields_UserRoleFactory();
        self;
    }
    method getInstance_0() {
        $jci_UserRoleFactory or org::allbinary::business::user::role::UserRoleFactory.jclinit;
        return $jsf_UserRoleFactory__instance;
    }
}


JR.register('org::allbinary::business::user::role::UserRoleFactory', org::allbinary::business::user::role::UserRoleFactory);


# Generated Code Do Not Modify
# package org.allbinary.business.user.role
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicUserRoleFactory;
my $jsf_BasicUserRoleFactory__instance = Any;

class org::allbinary::business::user::role::BasicUserRoleFactory is java::lang::Object {
    has $.jf_INACTIVITYTIMEOUT is rw = 0;
    has $.jf_CUSTOMERTIMEOUT is rw = 0;
    has $.jf_CUSTOMERMAXSESSIONTIME is rw = 0;
    has $.jf_MAXSESSIONTIME is rw = 0;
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

    submethod TWEAK() { $jci_BasicUserRoleFactory or org::allbinary::business::user::role::BasicUserRoleFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicUserRoleFactory;
        $jci_BasicUserRoleFactory = True;
        $jsf_BasicUserRoleFactory__instance = JR.c('org::allbinary::business::user::role::BasicUserRoleFactory').new.jinit_BasicUserRoleFactory_0();
    }
    method jsget_instance() is rw { $jci_BasicUserRoleFactory or org::allbinary::business::user::role::BasicUserRoleFactory.jclinit; $jsf_BasicUserRoleFactory__instance }

    method initFields_BasicUserRoleFactory() {
        $!jf_INACTIVITYTIMEOUT = 360000000;
        $!jf_CUSTOMERTIMEOUT = 360000000;
        $!jf_CUSTOMERMAXSESSIONTIME = 360000000;
        $!jf_MAXSESSIONTIME = 360000000;
        $!jf_INSTALLER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_4('Installer', 16, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_ADMINISTRATOR = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_4('Administrator', 0, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_CUSTOMER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('CustomerUser', 'Customer User', 1, $!jf_CUSTOMERTIMEOUT, $!jf_CUSTOMERMAXSESSIONTIME);
        $!jf_SUBSCRIBERCUSTOMER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('SubscriberUser', 'Subscriber User', 2, $!jf_CUSTOMERTIMEOUT, $!jf_CUSTOMERMAXSESSIONTIME);
        $!jf_WHOLESALECUSTOMER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('WholesaleUser', 'Wholesale User', 3, $!jf_CUSTOMERTIMEOUT, $!jf_CUSTOMERMAXSESSIONTIME);
        $!jf_STOREMANAGER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('StoreManager', 'Store Manager', 4, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_PRODUCTMANAGER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('ProductManager', 'Product Manager', 5, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_CUSTOMERMANAGER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('UserManager', 'User Manager', 6, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_PAYMENTMANAGER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('PaymentManager', 'Payment Manager', 7, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_ORDERMANAGER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('OrderManager', 'Order Manager', 8, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_WEBMANAGER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('WebManager', 'Web Manager', 9, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_REVIEWER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_4('Reviewer', 10, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_SHIPPING = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_4('Shipping', 11, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_ADJUSTER = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_4('Adjuster', 12, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_WORKFLOWEDITOR = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('WorkFlowEditor', 'WorkFlow Editor', 13, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_WIZARD = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('WizardUser', 'Wizard User', 14, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        $!jf_VIEWEDITOR = JR.c('org::allbinary::business::user::role::BasicUserRole').new.jinit_BasicUserRole_5('ViewEditor', 'View Editor', 15, $!jf_MAXSESSIONTIME, $!jf_INACTIVITYTIMEOUT);
        self;
    }

    method jinit_BasicUserRoleFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicUserRoleFactory();
        self;
    }
    method getInstance_0() {
        $jci_BasicUserRoleFactory or org::allbinary::business::user::role::BasicUserRoleFactory.jclinit;
        return $jsf_BasicUserRoleFactory__instance;
    }
}


JR.register('org::allbinary::business::user::role::BasicUserRoleFactory', org::allbinary::business::user::role::BasicUserRoleFactory);


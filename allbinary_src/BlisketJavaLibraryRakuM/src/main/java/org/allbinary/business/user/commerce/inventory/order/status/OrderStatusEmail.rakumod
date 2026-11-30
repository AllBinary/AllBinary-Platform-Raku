# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order.status
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrderStatusEmail;

class org::allbinary::business::user::commerce::inventory::order::status::OrderStatusEmail is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_orderHistory is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_user is rw = Any;

    submethod TWEAK() { $jci_OrderStatusEmail or org::allbinary::business::user::commerce::inventory::order::status::OrderStatusEmail.jclinit; }

    method jclinit() {
        return if $jci_OrderStatusEmail;
        $jci_OrderStatusEmail = True;
    }

    method initFields_OrderStatusEmail() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_OrderStatusEmail_2($abeClientInformation is copy, $orderHistory is copy) {
        self.jinit_Object_0();
        self.initFields_OrderStatusEmail();
        $!jf_abeClientInformation = $abeClientInformation;
        $!jf_orderHistory = $orderHistory;
        my $storeName = $orderHistory.getStoreName_0();
        $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
        $!jf_user = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getUser_1($orderHistory.getUserName_0());
        self;
    }
    method process_0() {
        self.notifyStoreAdmin_0();
        self.notifyUser_0();
    }
    method notifyStoreAdmin_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.putF_3('Order Email', self, 'emailStoreAdmin');
            }
            my $adminEmailSubject = (JR.s((JR.s('Order ') ~ JR.s($!jf_orderHistory.getStatus_0()))) ~ JR.s(' Attempt'));
            my $adminEmailTextBody = (JR.s((JR.s((JR.s('Order attempt: ') ~ JR.s($!jf_orderHistory.getId_0()))) ~ JR.s(' Preprocessing by: '))) ~ JR.s($!jf_user.getUserName_0()));
            my $adminBasicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::AdminEmailInfo').new.jinit_AdminEmailInfo_2($adminEmailSubject, $adminEmailTextBody);
            my $storeAdminBasicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::StoreEmailInfo').new.jinit_StoreEmailInfo_3($!jf_storeFrontInterface, $adminEmailSubject, $adminEmailTextBody);
            my $storeAdminEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($storeAdminBasicEmailInfo);
            my $adminEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($adminBasicEmailInfo);
            my $userEmailEventNameData = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').getInstance_1($!jf_orderHistory.getStatus_0());
            my $adminUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons').getInstance_0().getInstance_2($!jf_abeClientInformation, $userEmailEventNameData);
            my $storeAdminUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons').getInstance_0().getInstance_3($userEmailEventNameData, $!jf_abeClientInformation, $!jf_storeFrontInterface);
            $storeAdminUserEmailEventHandler.receiveEmailInfo_2($userEmailEventNameData, $storeAdminEmailInfo);
            $adminUserEmailEventHandler.receiveEmailInfo_2($userEmailEventNameData, $adminEmailInfo);
            CATCH { default {
                my $jcaughtN74657 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74657, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74657;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'emailAdmin', $e);
            }
                } else {
                    JR.throw($jcaughtN74657);
                }
            } }
        }
    }
    method notifyUser_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.putF_3('Email User', self, 'notifyUser()');
            }
            my $subject = (JR.s((JR.s('Order ') ~ JR.s($!jf_orderHistory.getStatus_0()))) ~ JR.s(' Attempt'));
            my $textBody = (JR.s((JR.s((JR.s('Order attempt: ') ~ JR.s($!jf_orderHistory.getId_0()))) ~ JR.s(' Preprocessing by: '))) ~ JR.s($!jf_user.getUserName_0()));
            my $basicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::StoreEmailInfo').new.jinit_StoreEmailInfo_3($!jf_storeFrontInterface, $subject, $textBody);
            my $emailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($basicEmailInfo);
            my $userEmailEventNameData = JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').getInstance_1($!jf_orderHistory.getStatus_0());
            my $userEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons').getInstance_0().getInstance_3($!jf_abeClientInformation, $userEmailEventNameData, $!jf_user);
            $userEmailEventHandler.receiveEmailInfo_2($userEmailEventNameData, $emailInfo);
            CATCH { default {
                my $jcaughtN75663 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75663, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75663;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'notifyUser', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN75663);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::order::status::OrderStatusEmail', org::allbinary::business::user::commerce::inventory::order::status::OrderStatusEmail);


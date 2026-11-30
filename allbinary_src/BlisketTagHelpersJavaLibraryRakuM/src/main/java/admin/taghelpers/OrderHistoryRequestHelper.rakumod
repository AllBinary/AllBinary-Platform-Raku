# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_OrderHistoryRequestHelper;

class admin::taghelpers::OrderHistoryRequestHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_groupId is rw = Any;
    has $.jf_status is rw = Any;

    submethod TWEAK() { $jci_OrderHistoryRequestHelper or admin::taghelpers::OrderHistoryRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryRequestHelper;
        $jci_OrderHistoryRequestHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_OrderHistoryRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_OrderHistoryRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_OrderHistoryRequestHelper();
        $!jf_request = $pageContext.getRequest_0();
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_id = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID);
        $!jf_groupId = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_GROUP);
        $!jf_status = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS);
    }
    method setOrderStatus_0() {
        {
            if (($!jf_groupId.compareTo_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO) != 0)) {
                if (JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory').getInstance_0().isEverythingShipped_1($!jf_id)) {
                    $!jf_status = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPED;
                } else {
                    $!jf_status = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PARTIALLYSHIPPED;
                }
            }
            my $success = (JR.s('Status successfully set to: ') ~ JR.s($!jf_status));
            JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0().setStatus_2($!jf_id, $!jf_status);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3('Success', self, 'setOrderStatus()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN73746 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73746, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73746;
            my $error = 'Failed to set order status';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setOrderStatus()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN73746);
                }
            } }
        }
    }
    method setOrderStatus_1($newStatus is copy) {
        {
            if ((!($newStatus).defined)) {
                $newStatus = $!jf_status;
            }
            my $success = (JR.s('Status successfully set to: ') ~ JR.s($newStatus));
            JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0().setStatus_2($!jf_id, $newStatus);
            my $orderHistory = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0().getOrder_1($!jf_id);
            JR.c('org::allbinary::business::user::commerce::inventory::order::status::OrderStatusEmail').new.jinit_OrderStatusEmail_2($!jf_abeClientInformation, $orderHistory).process_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3('Success', self, 'setOrderStatus()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN74392 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74392, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74392;
            my $error = 'Failed to view order table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setOrderStatus(newStatus)', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74392);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::OrderHistoryRequestHelper', admin::taghelpers::OrderHistoryRequestHelper);


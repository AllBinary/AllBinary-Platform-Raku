# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_OrderHistoryHelper;

class taghelpers::OrderHistoryHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;
    has $.jf_pageContext is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_streetAddress is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_groupId is rw = Any;
    has $.jf_status is rw = Any;
    has $.jf_newStatus is rw = Any;

    submethod TWEAK() { $jci_OrderHistoryHelper or taghelpers::OrderHistoryHelper.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryHelper;
        $jci_OrderHistoryHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_OrderHistoryHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderHistoryHelper_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_OrderHistoryHelper();
        $!jf_propertiesHashMap = $propertiesHashMap;
        $!jf_pageContext = $pageContext;
        $!jf_request = $pageContext.getRequest_0();
        my $storeName = $propertiesHashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        $!jf_newStatus = $propertiesHashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS);
        if ((($storeName).defined)) {
            $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
        }
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_id = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID);
        $!jf_groupId = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_GROUP);
        if ((!($!jf_newStatus).defined)) {
            $!jf_newStatus = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS);
        }
    }
    method setOrderStatus_0() {
        {
            my $success = (JR.s('Status successfully set to: ') ~ JR.s($!jf_status));
            my $orderReviewInterface = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory').getInstance_1($!jf_id);
            my $status = $orderReviewInterface.getStatus_0();
            if (($status.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELLED) == 0)) {
                return (JR.s((JR.s('Order ') ~ JR.s($!jf_id))) ~ JR.s(' Already Cancelled<br/>'));
            } elsif (($status.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPED) == 0)) {
                return (JR.s((JR.s('Order ') ~ JR.s($!jf_id))) ~ JR.s(' Already Shipped. You can\'t cancel a shipped order.<br/>'));
            } elsif (($status.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PREPROCESSING) == 0)) {
                return (JR.s((JR.s('Order ') ~ JR.s($!jf_id))) ~ JR.s(' has been cancelled.<br/>'));
            } elsif (($status.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PARTIALLYSHIPPED) == 0)) {
                return (JR.s((JR.s('Order ') ~ JR.s($!jf_id))) ~ JR.s(' Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>'));
            } elsif (($status.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_PROCESSING) == 0)) {
                my $orderHistoryEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0();
                $orderHistoryEntityInterface.setStatus_2($!jf_id, $!jf_newStatus);
                return (JR.s((JR.s('Order ') ~ JR.s($!jf_id))) ~ JR.s(' has been cancelled.<br/>'));
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'setOrderStatus()');
            }
            return 'Error Setting Order Status';
            CATCH { default {
                my $jcaughtN74524 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74524, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74524;
            my $error = 'Failed to set order status';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setOrderStatus()', $e);
            }
            return (JR.s((JR.s((JR.s((JR.s($error) ~ JR.s('<br/>'))) ~ JR.s('Exception: '))) ~ JR.str($e))) ~ JR.s('<br/>'));
                } else {
                    JR.throw($jcaughtN74524);
                }
            } }
        }
    }
}


JR.register('taghelpers::OrderHistoryHelper', taghelpers::OrderHistoryHelper);


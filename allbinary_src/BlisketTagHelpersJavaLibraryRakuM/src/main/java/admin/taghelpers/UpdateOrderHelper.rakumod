# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_UpdateOrderHelper;

class admin::taghelpers::UpdateOrderHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_entryId is rw = Any;
    has $.jf_orderId is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_shipDate is rw = Any;
    has $.jf_orderDate is rw = Any;
    has $.jf_transDate is rw = Any;
    has $.jf_cancelDate is rw = Any;
    has $.jf_status is rw = Any;
    has $.jf_paymentMethod is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_type is rw = Any;
    has $.jf_expiration is rw = Any;
    has $.jf_number is rw = Any;
    has $.jf_encryption is rw = Any;
    has $.jf_billingName is rw = Any;
    has $.jf_billingStreet is rw = Any;
    has $.jf_billingCity is rw = Any;
    has $.jf_billingState is rw = Any;
    has $.jf_billingCode is rw = Any;
    has $.jf_billingCountry is rw = Any;
    has $.jf_shippingName is rw = Any;
    has $.jf_shippingStreet is rw = Any;
    has $.jf_shippingCity is rw = Any;
    has $.jf_shippingState is rw = Any;
    has $.jf_shippingCode is rw = Any;
    has $.jf_shippingCountry is rw = Any;
    has $.jf_shippingMethodName is rw = Any;
    has $.jf_subTotal is rw = Any;
    has $.jf_shippingCost is rw = Any;
    has $.jf_tax is rw = Any;
    has $.jf_total is rw = Any;
    has $.jf_special is rw = Any;
    has $.jf_userComment is rw = Any;
    has $.jf_userCancelComment is rw = Any;
    has $.jf_storeComment is rw = Any;
    has $.jf_storeCancelComment is rw = Any;

    submethod TWEAK() { $jci_UpdateOrderHelper or admin::taghelpers::UpdateOrderHelper.jclinit; }

    method jclinit() {
        return if $jci_UpdateOrderHelper;
        $jci_UpdateOrderHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_UpdateOrderHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_UpdateOrderHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_UpdateOrderHelper();
        $!jf_request = $pageContext.getRequest_0();
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_entryId = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ID);
        $!jf_orderId = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID);
        $!jf_userName = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
        $!jf_storeName = $!jf_request.getParameter_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        $!jf_shipDate = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDDATE);
        $!jf_orderDate = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_ORDERDATE);
        $!jf_transDate = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TRANSDATE);
        $!jf_cancelDate = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELDATE);
        $!jf_status = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS);
        $!jf_paymentMethod = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_METHOD);
        $!jf_name = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NAME);
        $!jf_type = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TYPE);
        $!jf_expiration = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_EXPIRATION);
        $!jf_number = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NUMBER);
        $!jf_encryption = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENCRYPTION);
        $!jf_billingName = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_NAME);
        $!jf_billingStreet = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_STREET);
        $!jf_billingCity = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_CITY);
        $!jf_billingState = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_STATE);
        $!jf_billingCode = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_CODE);
        $!jf_billingCountry = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_COUNTRY);
        $!jf_shippingName = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_NAME);
        $!jf_shippingStreet = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STREET);
        $!jf_shippingCity = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CITY);
        $!jf_shippingState = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STATE);
        $!jf_shippingCode = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CODE);
        $!jf_shippingCountry = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_COUNTRY);
        $!jf_shippingMethodName = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME);
        $!jf_subTotal = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SUBTOTAL);
        $!jf_shippingCost = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPINGCOST);
        $!jf_tax = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TAX);
        $!jf_total = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TOTAL);
        $!jf_special = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_SPECIAL);
        $!jf_userComment = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_CUSTOMERCOMMENT);
        $!jf_userCancelComment = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_CUSTOMERCANCELCOMMENT);
        $!jf_storeComment = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_STORECOMMENT);
        $!jf_storeCancelComment = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_STORECANCELCOMMENT);
    }
    method update_0() {
        {
            my $success = 'Successful update';
            my $orderHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $whereHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $orderHashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ID, $!jf_entryId);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID, $!jf_orderId);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $!jf_userName);
            $orderHashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDDATE, $!jf_shipDate);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_ORDERDATE, $!jf_orderDate);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TRANSDATE, $!jf_transDate);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELDATE, $!jf_cancelDate);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS, $!jf_status);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_METHOD, $!jf_paymentMethod);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NAME, $!jf_name);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TYPE, $!jf_type);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_EXPIRATION, $!jf_expiration);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_NAME, $!jf_billingName);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_STREET, $!jf_billingStreet);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_CITY, $!jf_billingCity);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_STATE, $!jf_billingState);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_CODE, $!jf_billingCode);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_COUNTRY, $!jf_billingCountry);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_NAME, $!jf_shippingName);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STREET, $!jf_shippingStreet);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CITY, $!jf_shippingCity);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STATE, $!jf_shippingState);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CODE, $!jf_shippingCode);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_COUNTRY, $!jf_shippingCountry);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME, $!jf_shippingMethodName);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SUBTOTAL, $!jf_subTotal);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPINGCOST, $!jf_shippingCost);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TAX, $!jf_tax);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TOTAL, $!jf_total);
            $orderHashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_SPECIAL, $!jf_special);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_CUSTOMERCOMMENT, $!jf_userComment);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_CUSTOMERCANCELCOMMENT, $!jf_userCancelComment);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_STORECOMMENT, $!jf_storeComment);
            $orderHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_STORECANCELCOMMENT, $!jf_storeCancelComment);
            $whereHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID, $!jf_orderId);
            JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0().update_2($whereHashMap, $orderHashMap);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN74867 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74867, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74867;
            my $error = 'Failed to update order table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74867);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::UpdateOrderHelper', admin::taghelpers::UpdateOrderHelper);


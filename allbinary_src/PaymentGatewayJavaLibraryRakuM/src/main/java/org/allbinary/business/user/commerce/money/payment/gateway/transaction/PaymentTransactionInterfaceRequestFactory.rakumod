# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentTransactionInterfaceRequestFactory;
my $jsf_PaymentTransactionInterfaceRequestFactory__instance = Any;

class org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceRequestFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_PaymentTransactionInterfaceRequestFactory or org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceRequestFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentTransactionInterfaceRequestFactory;
        $jci_PaymentTransactionInterfaceRequestFactory = True;
        $jsf_PaymentTransactionInterfaceRequestFactory__instance = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceRequestFactory').new.jinit_PaymentTransactionInterfaceRequestFactory_0();
    }
    method jsget_instance() is rw { $jci_PaymentTransactionInterfaceRequestFactory or org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceRequestFactory.jclinit; $jsf_PaymentTransactionInterfaceRequestFactory__instance }

    method initFields_PaymentTransactionInterfaceRequestFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_PaymentTransactionInterfaceRequestFactory or org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceRequestFactory.jclinit;
        return $jsf_PaymentTransactionInterfaceRequestFactory__instance;
    }
    method jinit_PaymentTransactionInterfaceRequestFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentTransactionInterfaceRequestFactory();
        self;
    }
    method getInstance_1($transformInfoInterface is copy) {
        {
            my $httpTransformInfoInterface = $transformInfoInterface;
            my $pageContext = $httpTransformInfoInterface.getPageContext_0();
            my $httpServletRequest = $pageContext.getRequest_0();
            my $command = $httpServletRequest.getParameter_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_ADMINCOMMAND);
            if (((($command).defined) && ($command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_AUTHORIZEFORMEVALBODYONERROR) == 0))) {
                return self.generateFromTestData_1($transformInfoInterface);
            } else {
                my $propertiesHashMap = $httpTransformInfoInterface.getPropertiesHashMap_0();
                my $weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($propertiesHashMap, $pageContext);
                my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($weblisketSession.getStoreName_0());
                my $order = $weblisketSession.getOrder_0();
                my $orderId = $order.getId_0();
                my $orderHistoryEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory').getInstance_0();
                my $orderReview = $orderHistoryEntityInterface.getOrder_1($orderId);
                my $orderPaymentInfo = $orderReview.getPaymentInfo_0();
                $orderPaymentInfo.setTransactionType_1(JR.c('org::allbinary::business::user::commerce::money::payment::types::TransactionTypeFactory').getInstance_0().jf_SALE.toString_0());
                $orderPaymentInfo.setTenderType_1(JR.c('org::allbinary::business::user::commerce::money::payment::types::TenderTypeFactory').getInstance_0().jf_CREDITCARD.toString_0());
                $orderReview.setPaymentInfo_1($orderPaymentInfo);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENT)) {
                    $!jf_logUtil.putF_3($orderReview.getId_0(), self, 'getPaymentTransactionInterface()');
                }
                my $paymentTransactionInterface = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactory').getInstance_0().getInstance_1($orderReview);
                return $paymentTransactionInterface;
            }
            CATCH { default {
                my $jcaughtN75989 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75989, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75989;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENTERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getPaymentTransactionInterface()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN75989);
                }
            } }
        }
    }
    method generateFromTestData_1($transformInfoInterface is copy) {
        {
            my $httpTransformInfoInterface = $transformInfoInterface;
            my $propertiesHashMap = $httpTransformInfoInterface.getPropertiesHashMap_0();
            my $pageContext = $httpTransformInfoInterface.getPageContext_0();
            my $weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($propertiesHashMap, $pageContext);
            my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($weblisketSession.getStoreName_0());
            my $httpServletRequest = $pageContext.getRequest_0();
            my $gatewayName = $weblisketSession.getPaymentMethod_0();
            if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($gatewayName)) {
                $gatewayName = $httpServletRequest.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0());
            }
            my $transactionType = $httpServletRequest.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TRANSACTIONTYPE);
            my $tenderType = $httpServletRequest.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TENDERTYPE);
            my $payment = JR.c('org::allbinary::business::user::commerce::money::payment::Payment').new.jinit_Payment_0();
            $payment.setTransactionType_1($transactionType);
            $payment.setTenderType_1($tenderType);
            my $orderReview = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistory').new.jinit_OrderHistory_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::Basket').new.jinit_Basket_0());
            $orderReview.setStoreName_1($storeFrontInterface.getName_0());
            $orderReview.setPaymentMethod_1($gatewayName);
            $orderReview.setUserName_1('testing');
            my $orderId = $httpServletRequest.getParameter_1('orderNumber');
            if (((!($orderId).defined) || ($orderId.compareTo_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING) == 0))) {
                $orderId = JR.c('org::allbinary::data::generator::OrderIdGenerator').new.jinit_OrderIdGenerator_0().getNext_0();
                $orderReview.setId_1($orderId);
                my $account = $httpServletRequest.getParameter_1('account');
                my $expirationDate = $httpServletRequest.getParameter_1('expirationDate');
                my $checkNumber = $httpServletRequest.getParameter_1('checkNumber');
                my $driversLicense = $httpServletRequest.getParameter_1('driversLicense');
                my $magneticInkCheckReader = $httpServletRequest.getParameter_1('magneticInkCheckReader');
                my $aba = $httpServletRequest.getParameter_1('aba');
                my $accountType = $httpServletRequest.getParameter_1('accountType');
                my $name = $httpServletRequest.getParameter_1('name');
                $payment.setName_1($name);
                $payment.setNumber_1($account);
                $payment.setExpiration_1($expirationDate);
                $payment.setCheckNumber_1($checkNumber);
                $payment.setDriversLicense_1($driversLicense);
                $payment.setMagneticInkCheckReader_1($magneticInkCheckReader);
                $payment.setAba_1($aba);
                $payment.setAccountType_1($accountType);
                my $street = $httpServletRequest.getParameter_1('street');
                my $city = $httpServletRequest.getParameter_1('city');
                my $state = $httpServletRequest.getParameter_1('state');
                my $zip = $httpServletRequest.getParameter_1('zip');
                my $streetAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_0();
                $streetAddress.setName_1($name);
                $streetAddress.setStreet_1($street);
                $streetAddress.setCity_1($city);
                $streetAddress.setState_1($state);
                $streetAddress.setCode_1($zip);
                my $email = $httpServletRequest.getParameter_1('email');
                my $amount = $httpServletRequest.getParameter_1('amount');
                $orderReview.setTotal_1(JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_1($amount));
                $orderReview.setBillingAddress_1($streetAddress);
            } else {
                $orderReview.setId_1($orderId);
            }
            $orderReview.setPaymentInfo_1($payment);
            my $paymentTransactionInterface = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactory').getInstance_0().getInstance_1($orderReview);
            return $paymentTransactionInterface;
            CATCH { default {
                my $jcaughtN77265 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77265, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77265;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENTERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'generatePaymentTransactionInterfaceFromTestData()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN77265);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceRequestFactory', org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceRequestFactory);


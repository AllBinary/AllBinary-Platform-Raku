# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_OrderHelper;

class admin::taghelpers::OrderHelper is admin::taghelpers::TagHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;
    has $.jf_pageContext is rw = Any;
    has $.jf_request is rw = Any;

    submethod TWEAK() { $jci_OrderHelper or admin::taghelpers::OrderHelper.jclinit; }

    method jclinit() {
        return if $jci_OrderHelper;
        $jci_OrderHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_OrderHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderHelper_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_OrderHelper();
        $!jf_propertiesHashMap = $propertiesHashMap;
        $!jf_pageContext = $pageContext;
        $!jf_request = $pageContext.getRequest_0();
        my $storeName = $propertiesHashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($storeName))) {
            $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
        }
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($!jf_propertiesHashMap, $!jf_pageContext);
        self;
    }
    method setPaymentGateway_0() {
        {
            my $paymentGatewayBoolean = False;
            my $orderInterface = $!jf_weblisketSession.getOrder_0();
            my $requestPaymentGateway = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0());
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($requestPaymentGateway))) {
                $!jf_weblisketSession.setPaymentMethod_1($requestPaymentGateway);
                $orderInterface.setPaymentMethod_1($requestPaymentGateway);
                $paymentGatewayBoolean = True;
            }
            my $paymentGatewayEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0();
            my $paymentTypeVector = $paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1($!jf_weblisketSession.getStoreName_0());
            if (($paymentTypeVector.size_0() == 1)) {
                my $paymentType = $paymentTypeVector.get_1(0);
                my $paymentGatewayInterface = $paymentGatewayEntityInterface.getPaymentGatewayInterface_2($!jf_weblisketSession.getStoreName_0(), $paymentType);
                my $paymentGateway = $paymentGatewayInterface.getName_0();
                $!jf_weblisketSession.setPaymentMethod_1($paymentGateway);
                $orderInterface.setPaymentMethod_1($paymentGateway);
                $paymentGatewayBoolean = True;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Successfully set PaymentGateway Order: ');
                $stringBuffer.append_1($orderInterface.getId_0());
                $stringBuffer.append_1(' to: ');
                $stringBuffer.append_1($orderInterface.getPaymentMethod_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'setPaymentGateway()');
            }
            return $paymentGatewayBoolean;
            CATCH { default {
                my $jcaughtN75909 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75909, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75909;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Failed to set PaymentGateway for Order: ');
                {
                    my $orderInterface = $!jf_weblisketSession.getOrder_0();
                    if ((($orderInterface).defined)) {
                        $stringBuffer.append_1($orderInterface.getId_0());
                        $stringBuffer.append_1(' to: ');
                        $stringBuffer.append_1($orderInterface.getPaymentMethod_0());
                    }
                    CATCH { default {
                        my $jcaughtN77123 = JR.caught($_);
                        if (JR.instanceOf($jcaughtN77123, JR.c('java::lang::Exception'))) {
                            my $ex = $jcaughtN77123;
                    $stringBuffer.append_1(' Exception Getting');
                        } else {
                            JR.throw($jcaughtN77123);
                        }
                    } }
                }
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self, 'setPaymentGateway()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN75909);
                }
            } }
        }
    }
    method process_0() {
        {
            my $order = $!jf_weblisketSession.getOrder_0();
            $order.setStoreName_1($!jf_storeFrontInterface.getName_0());
            my $result = JR.c('org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil').getInstance_0().process_2($!jf_weblisketSession.getUserName_0(), $order);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3((JR.s('Successfully Processed Order: ') ~ JR.s($result)), self, 'processOrder()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN77502 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77502, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77502;
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Failed to Process Order: ');
            {
                $stringBuffer.append_1($!jf_weblisketSession.getOrder_0().getId_0());
                CATCH { default {
                    my $jcaughtN77904 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN77904, JR.c('java::lang::Exception'))) {
                        my $ex = $jcaughtN77904;
                $stringBuffer.append_1(' Exception Getting Id');
                    } else {
                        JR.throw($jcaughtN77904);
                    }
                } }
            }
            my $error = $stringBuffer.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN77502);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::OrderHelper', admin::taghelpers::OrderHelper);


# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactoryInterface;
my $jci_PaymentGatewayInterfaceFactory;

class org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory is java::lang::Object does org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactoryInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayInterfaceFactory or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayInterfaceFactory;
        $jci_PaymentGatewayInterfaceFactory = True;
    }

    method initFields_PaymentGatewayInterfaceFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentGatewayInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentGatewayInterfaceFactory();
        self;
    }
    multi method getInstance_1($httpServletRequest is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENT)) {
                $!jf_logUtil.putF_3('Getting', self, $commonStrings.jf_GET_INSTANCE);
            }
            return self.getInstance_1(JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($httpServletRequest).toHashMap_0());
            CATCH { default {
                my $jcaughtN70575 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70575, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70575;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENTERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getInstance(HttpServletRequest)', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70575);
                }
            } }
        }
    }
    multi method getInstance_1($paymentType is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType')) }) {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0(), $paymentType.getName_0());
        return self.getInstance_1($hashMap);
    }
    multi method getInstance_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            my $gatewayName = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0());
            my $paymentType = JR.c('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil').getInstance_0().get_1($gatewayName);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENT)) {
                $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Getting PaymentGatewayInterface for PaymentType: ') ~ JR.s($paymentType.getName_0()))) ~ JR.s(' with: '))) ~ JR.str($hashMap)), self, $commonStrings.jf_GET_INSTANCE);
            }
            my $paymentGatewayInterfaceFactoryInterface = $paymentType.getPaymentGatewayInterfaceFactoryInterface_0();
            return $paymentGatewayInterfaceFactoryInterface.getInstance_1($hashMap);
            CATCH { default {
                my $jcaughtN71220 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71220, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71220;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENTERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71220);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory', org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory);


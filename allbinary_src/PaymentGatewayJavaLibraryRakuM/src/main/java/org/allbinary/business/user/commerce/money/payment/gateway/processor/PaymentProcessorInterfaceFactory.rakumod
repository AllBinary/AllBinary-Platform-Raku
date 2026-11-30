# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.processor
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentProcessorInterfaceFactory;
my $jsf_PaymentProcessorInterfaceFactory__instance = Any;

class org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PaymentProcessorInterfaceFactory or org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentProcessorInterfaceFactory;
        $jci_PaymentProcessorInterfaceFactory = True;
        $jsf_PaymentProcessorInterfaceFactory__instance = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactory').new.jinit_PaymentProcessorInterfaceFactory_0();
    }
    method jsget_instance() is rw { $jci_PaymentProcessorInterfaceFactory or org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactory.jclinit; $jsf_PaymentProcessorInterfaceFactory__instance }

    method initFields_PaymentProcessorInterfaceFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_PaymentProcessorInterfaceFactory or org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactory.jclinit;
        return $jsf_PaymentProcessorInterfaceFactory__instance;
    }
    method jinit_PaymentProcessorInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentProcessorInterfaceFactory();
        self;
    }
    method getInstance_1($transformInfoInterface is copy) {
        {
            my $paymentTransactionInterface = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceRequestFactory').getInstance_0().getInstance_1($transformInfoInterface);
            my $gatewayName = $paymentTransactionInterface.getOrderHistory_0().getPaymentMethod_0();
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($gatewayName))) {
                my $paymentType = JR.c('org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil').getInstance_0().get_1($gatewayName);
                my $paymentProcessorInterfaceFactoryInterface = $paymentType.getPaymentProcessorInterfaceFactoryInterface_0();
                return $paymentProcessorInterfaceFactoryInterface.getInstance_2($transformInfoInterface, $paymentTransactionInterface);
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Error Getting PaymentProcessorInterface'));
            CATCH { default {
                my $jcaughtN70676 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70676, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70676;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENTERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70676);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactory', org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactory);


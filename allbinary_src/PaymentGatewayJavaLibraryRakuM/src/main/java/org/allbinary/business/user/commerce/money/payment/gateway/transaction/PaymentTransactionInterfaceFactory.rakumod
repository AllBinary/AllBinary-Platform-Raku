# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentTransactionInterfaceFactory;
my $jsf_PaymentTransactionInterfaceFactory__instance = Any;

class org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PaymentTransactionInterfaceFactory or org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentTransactionInterfaceFactory;
        $jci_PaymentTransactionInterfaceFactory = True;
        $jsf_PaymentTransactionInterfaceFactory__instance = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactory').new.jinit_PaymentTransactionInterfaceFactory_0();
    }
    method jsget_instance() is rw { $jci_PaymentTransactionInterfaceFactory or org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactory.jclinit; $jsf_PaymentTransactionInterfaceFactory__instance }

    method initFields_PaymentTransactionInterfaceFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_PaymentTransactionInterfaceFactory or org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactory.jclinit;
        return $jsf_PaymentTransactionInterfaceFactory__instance;
    }
    method jinit_PaymentTransactionInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentTransactionInterfaceFactory();
        self;
    }
    method getInstance_1($orderReview is copy) {
        {
            my $gatewayName = $orderReview.getPaymentMethod_0();
            if ((($gatewayName).defined)) {
                my $paymentType = JR.c('org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil').getInstance_0().get_1($gatewayName);
                my $paymentTransactionInterfaceFactoryInterface = $paymentType.getPaymentTransactionInterfaceFactoryInterface_0();
                my $paymentTransactionInterface = $paymentTransactionInterfaceFactoryInterface.getInstance_1($orderReview);
                return $paymentTransactionInterface;
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s((JR.s('Failed to create PaymentTransactionInterface: ') ~ JR.s('GatewayName is: '))) ~ JR.s($gatewayName))));
            CATCH { default {
                my $jcaughtN70624 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70624, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70624;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENTERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4('Failed to generate test data', self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70624);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactory', org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactory);


# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentType;

class org::allbinary::business::user::commerce::money::payment::types::PaymentType is java::lang::Object {
    has $.jf_basicPaymentType is rw = Any;
    has $.jf_paymentTransactionInterfaceFactoryInterface is rw = Any;
    has $.jf_paymentProcessorInterfaceFactoryInterface is rw = Any;

    submethod TWEAK() { $jci_PaymentType or org::allbinary::business::user::commerce::money::payment::types::PaymentType.jclinit; }

    method jclinit() {
        return if $jci_PaymentType;
        $jci_PaymentType = True;
    }

    method initFields_PaymentType() {
        self;
    }
    method jinit_PaymentType_1($basicPaymentType is copy) {
        self.jinit_Object_0();
        self.initFields_PaymentType();
        $!jf_basicPaymentType = $basicPaymentType;
        $!jf_paymentTransactionInterfaceFactoryInterface = Any;
        $!jf_paymentProcessorInterfaceFactoryInterface = Any;
        JR.c('org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil').getInstance_0().add_1(self);
        self;
    }
    method jinit_PaymentType_3($basicPaymentType is copy, $paymentTransactionInterfaceFactoryInterface is copy, $paymentProcessorInterfaceFactoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_PaymentType();
        $!jf_basicPaymentType = $basicPaymentType;
        $!jf_paymentTransactionInterfaceFactoryInterface = $paymentTransactionInterfaceFactoryInterface;
        $!jf_paymentProcessorInterfaceFactoryInterface = $paymentProcessorInterfaceFactoryInterface;
        JR.c('org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil').getInstance_0().add_1(self);
        self;
    }
    method getPaymentTransactionInterfaceFactoryInterface_0() {
        if ((!($!jf_paymentTransactionInterfaceFactoryInterface).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('PaymentTransactionInterfaceFactoryInterface is Null'));
        }
        return $!jf_paymentTransactionInterfaceFactoryInterface;
    }
    method getPaymentProcessorInterfaceFactoryInterface_0() {
        if ((!($!jf_paymentProcessorInterfaceFactoryInterface).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('PaymentProcessorInterfaceFactoryInterface is Null'));
        }
        return $!jf_paymentProcessorInterfaceFactoryInterface;
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.addAllList_1(self.getBasicPaymentType_0().toVector_0());
        if ((($!jf_paymentTransactionInterfaceFactoryInterface).defined)) {
            $vector.add_1(JR.getClass($!jf_paymentTransactionInterfaceFactoryInterface).getName_0());
        }
        if ((($!jf_paymentProcessorInterfaceFactoryInterface).defined)) {
            $vector.add_1(JR.getClass($!jf_paymentProcessorInterfaceFactoryInterface).getName_0());
        }
        return $vector;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.putAll_1(self.getBasicPaymentType_0().toHashMap_0());
        if ((($!jf_paymentTransactionInterfaceFactoryInterface).defined)) {
            $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE.toString_0(), JR.getClass($!jf_paymentTransactionInterfaceFactoryInterface).getName_0());
        }
        if ((($!jf_paymentProcessorInterfaceFactoryInterface).defined)) {
            $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE.toString_0(), JR.getClass($!jf_paymentProcessorInterfaceFactoryInterface).getName_0());
        }
        return $hashMap;
    }
    method getBasicPaymentType_0() {
        return $!jf_basicPaymentType;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::PaymentType', org::allbinary::business::user::commerce::money::payment::types::PaymentType);


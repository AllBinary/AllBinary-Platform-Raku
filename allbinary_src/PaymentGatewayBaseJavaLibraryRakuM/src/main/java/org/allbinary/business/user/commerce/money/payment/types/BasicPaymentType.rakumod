# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicPaymentType;

class org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_value is rw = Any;
    has $.jf_paymentGatewayInterfaceFactoryInterface is rw = Any;
    has $.jf_paymentGatewayDomNodeFactoryInterface is rw = Any;

    submethod TWEAK() { $jci_BasicPaymentType or org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType.jclinit; }

    method jclinit() {
        return if $jci_BasicPaymentType;
        $jci_BasicPaymentType = True;
    }

    method initFields_BasicPaymentType() {
        self;
    }
    method jinit_BasicPaymentType_1($paymentMethod is copy) {
        self.jinit_Object_0();
        self.initFields_BasicPaymentType();
        self.init_1($paymentMethod);
        self;
    }
    method jinit_BasicPaymentType_3($paymentMethod is copy, $paymentGatewayInterfaceFactoryInterface is copy, $paymentGatewayDomNodeFactoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_BasicPaymentType();
        self.init_1($paymentMethod);
        $!jf_paymentGatewayInterfaceFactoryInterface = $paymentGatewayInterfaceFactoryInterface;
        $!jf_paymentGatewayDomNodeFactoryInterface = $paymentGatewayDomNodeFactoryInterface;
        self;
    }
    method init_1($paymentMethod is copy) {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $UNDERSCORE = '_';
        $hashMap.put_2(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE, $UNDERSCORE);
        $hashMap.put_2(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP, $UNDERSCORE);
        $hashMap.put_2('-', $UNDERSCORE);
        my $replace = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_1($hashMap);
        $!jf_name = $replace.all_1($paymentMethod);
        $!jf_value = $paymentMethod;
        JR.c('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil').getInstance_0().add_1(self);
    }
    method getName_0() {
        return $!jf_name;
    }
    method getValue_0() {
        return $!jf_value;
    }
    method getPaymentGatewayInterfaceFactoryInterface_0() {
        if ((!($!jf_paymentGatewayInterfaceFactoryInterface).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('PaymentGatewayInterfaceFactoryInterface is Null'));
        }
        return $!jf_paymentGatewayInterfaceFactoryInterface;
    }
    method getPaymentGatewayDomNodeFactoryInterface_0() {
        if ((!($!jf_paymentGatewayDomNodeFactoryInterface).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('PaymentGatewayDomNodeFactoryInterface is Null'));
        }
        return $!jf_paymentGatewayDomNodeFactoryInterface;
    }
    method getKey_0() {
        return self.getName_0();
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.add_1($!jf_name);
        $vector.add_1($!jf_value);
        return $vector;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0(), $!jf_name);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_VALUE.toString_0(), $!jf_value);
        return $hashMap;
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType', org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType);


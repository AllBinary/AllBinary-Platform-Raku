# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicPaymentTypeUtil;
my $jsf_BasicPaymentTypeUtil__instance = Any;

class org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil is java::lang::Object {
    has $.jf_paymentTypeVector is rw = Any;

    submethod TWEAK() { $jci_BasicPaymentTypeUtil or org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil.jclinit; }

    method jclinit() {
        return if $jci_BasicPaymentTypeUtil;
        $jci_BasicPaymentTypeUtil = True;
        $jsf_BasicPaymentTypeUtil__instance = JR.c('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil').new.jinit_BasicPaymentTypeUtil_0();
    }
    method jsget_instance() is rw { $jci_BasicPaymentTypeUtil or org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil.jclinit; $jsf_BasicPaymentTypeUtil__instance }

    method initFields_BasicPaymentTypeUtil() {
        $!jf_paymentTypeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    
    method getInstance_0() {
        $jci_BasicPaymentTypeUtil or org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil.jclinit;
        return $jsf_BasicPaymentTypeUtil__instance;
    }
    method jinit_BasicPaymentTypeUtil_0() {
        self.jinit_Object_0();
        self.initFields_BasicPaymentTypeUtil();
        self;
    }
    method add_1($paymentType is copy) {
        $!jf_paymentTypeVector.add_1($paymentType);
    }
    method get_1($paymentTypeString is copy) {
        my $size = $!jf_paymentTypeVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $paymentType = $!jf_paymentTypeVector.get_1($i);
            if (($paymentType.getName_0().compareTo_1($paymentTypeString) == 0)) {
                return $paymentType;
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Unknown PaymentType: ') ~ JR.s($paymentTypeString))));
    }
    method isContain_1($paymentType is copy) {
        return $!jf_paymentTypeVector.contains_1($paymentType);
    }
    method difference_1($a_PaymentTypeVector is copy) {
        my $diff = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $!jf_paymentTypeVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $paymentType = $!jf_paymentTypeVector.get_1($i);
            if ((!$a_PaymentTypeVector.contains_1($paymentType))) {
                $diff.add_1($paymentType);
            }
        }
        }
        return $diff;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil', org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil);


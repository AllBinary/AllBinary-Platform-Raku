# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need java::io::Serializable;
my $jci_PaymentGatewayPrimaryKey;

class org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey is java::lang::Object does java::io::Serializable {
    has $.jf_storeName is rw = Any;
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayPrimaryKey or org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayPrimaryKey;
        $jci_PaymentGatewayPrimaryKey = True;
    }

    method initFields_PaymentGatewayPrimaryKey() {
        self;
    }
    method jinit_PaymentGatewayPrimaryKey_2($storeName is copy, $gatewayName is copy) {
        self.jinit_Object_0();
        self.initFields_PaymentGatewayPrimaryKey();
        self.setStoreName_1($storeName);
        self.setName_1($gatewayName);
        self;
    }
    method getStoreName_0() {
        return $!jf_storeName;
    }
    method setStoreName_1($storeName is copy) {
        $!jf_storeName = $storeName;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.classOf('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey').getName_0());
        $stringBuffer.append_1(JR.classOf('org::allbinary::business::context::modules::storefront::StoreFront').getName_0());
        $stringBuffer.append_1(' =');
        $stringBuffer.append_1(self.getStoreName_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1(JR.classOf('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGateway').getName_0());
        $stringBuffer.append_1('=');
        $stringBuffer.append_1(self.getName_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey', org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey);


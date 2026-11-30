# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::shipping::modules::ShippingInterface;
my $jci_BasicWeightShippingModule;

class org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModule is java::lang::Object does org::allbinary::business::user::commerce::shipping::modules::ShippingInterface {
    has $.jf_commonStrings is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_description is rw = Any;

    submethod TWEAK() { $jci_BasicWeightShippingModule or org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModule.jclinit; }

    method jclinit() {
        return if $jci_BasicWeightShippingModule;
        $jci_BasicWeightShippingModule = True;
    }

    method initFields_BasicWeightShippingModule() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_name = 'Basic Shipping (5 to 7 working days)';
        $!jf_description = 'We will soon provide a variety of shipping methods.';
        self;
    }
    method jinit_BasicWeightShippingModule_0() {
        self.jinit_Object_0();
        self.initFields_BasicWeightShippingModule();
        self;
    }
    method getCost_1($order is copy) {
        my $basket = $order.getBasket_0();
        my $money = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
        $money.add_1($basket.getTotalWeight_0());
        $money.multiply_1(1);
        $money.add_1('3.50');
        return $money;
    }
    method getDescription_0() {
        return $!jf_description;
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModule', org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModule);


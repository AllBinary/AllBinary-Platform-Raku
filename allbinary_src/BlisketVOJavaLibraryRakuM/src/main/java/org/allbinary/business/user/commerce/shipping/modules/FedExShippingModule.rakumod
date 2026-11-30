# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::shipping::modules::ShippingInterface;
my $jci_FedExShippingModule;

class org::allbinary::business::user::commerce::shipping::modules::FedExShippingModule is java::lang::Object does org::allbinary::business::user::commerce::shipping::modules::ShippingInterface {
    has $.jf_name is rw = Any;
    has $.jf_description is rw = Any;

    submethod TWEAK() { $jci_FedExShippingModule or org::allbinary::business::user::commerce::shipping::modules::FedExShippingModule.jclinit; }

    method jclinit() {
        return if $jci_FedExShippingModule;
        $jci_FedExShippingModule = True;
    }

    method initFields_FedExShippingModule() {
        $!jf_name = 'FedEx';
        $!jf_description = 'Fast Mail';
        self;
    }
    method jinit_FedExShippingModule_0() {
        self.jinit_Object_0();
        self.initFields_FedExShippingModule();
        self;
    }
    method getCost_1($order is copy) {
        return JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
    }
    method getDescription_0() {
        return $!jf_description;
    }
    method getName_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::business::user::commerce::shipping::modules::FedExShippingModule', org::allbinary::business::user::commerce::shipping::modules::FedExShippingModule);


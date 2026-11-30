# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::shipping::modules::ShippingInterface;
my $jci_UpsShippingModule;

class org::allbinary::business::user::commerce::shipping::modules::UpsShippingModule is java::lang::Object does org::allbinary::business::user::commerce::shipping::modules::ShippingInterface {
    has $.jf_name is rw = Any;
    has $.jf_description is rw = Any;

    submethod TWEAK() { $jci_UpsShippingModule or org::allbinary::business::user::commerce::shipping::modules::UpsShippingModule.jclinit; }

    method jclinit() {
        return if $jci_UpsShippingModule;
        $jci_UpsShippingModule = True;
    }

    method initFields_UpsShippingModule() {
        $!jf_name = 'UPS';
        $!jf_description = 'Brown Mail';
        self;
    }
    method jinit_UpsShippingModule_0() {
        self.jinit_Object_0();
        self.initFields_UpsShippingModule();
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


JR.register('org::allbinary::business::user::commerce::shipping::modules::UpsShippingModule', org::allbinary::business::user::commerce::shipping::modules::UpsShippingModule);


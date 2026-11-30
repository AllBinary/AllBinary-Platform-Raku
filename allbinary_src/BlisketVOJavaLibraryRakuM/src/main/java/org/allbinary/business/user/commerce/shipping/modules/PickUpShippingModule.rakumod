# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::shipping::modules::ShippingInterface;
my $jci_PickUpShippingModule;

class org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModule is java::lang::Object does org::allbinary::business::user::commerce::shipping::modules::ShippingInterface {
    has $.jf_commonStrings is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_description is rw = Any;

    submethod TWEAK() { $jci_PickUpShippingModule or org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModule.jclinit; }

    method jclinit() {
        return if $jci_PickUpShippingModule;
        $jci_PickUpShippingModule = True;
    }

    method initFields_PickUpShippingModule() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_name = 'No Shipping (For Pickup Orders Only)';
        $!jf_description = 'This shipping method is for pickup orders only.';
        self;
    }
    method jinit_PickUpShippingModule_0() {
        self.jinit_Object_0();
        self.initFields_PickUpShippingModule();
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


JR.register('org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModule', org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModule);


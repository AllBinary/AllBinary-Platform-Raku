# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::shipping::modules::ShippingInterface;
my $jci_NoShippingModule;

class org::allbinary::business::user::commerce::shipping::modules::NoShippingModule is java::lang::Object does org::allbinary::business::user::commerce::shipping::modules::ShippingInterface {
    has $.jf_commonStrings is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_description is rw = Any;

    submethod TWEAK() { $jci_NoShippingModule or org::allbinary::business::user::commerce::shipping::modules::NoShippingModule.jclinit; }

    method jclinit() {
        return if $jci_NoShippingModule;
        $jci_NoShippingModule = True;
    }

    method initFields_NoShippingModule() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_name = 'No Shipping';
        $!jf_description = 'This shipping method is for items that are not shipped.';
        self;
    }
    method jinit_NoShippingModule_0() {
        self.jinit_Object_0();
        self.initFields_NoShippingModule();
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


JR.register('org::allbinary::business::user::commerce::shipping::modules::NoShippingModule', org::allbinary::business::user::commerce::shipping::modules::NoShippingModule);


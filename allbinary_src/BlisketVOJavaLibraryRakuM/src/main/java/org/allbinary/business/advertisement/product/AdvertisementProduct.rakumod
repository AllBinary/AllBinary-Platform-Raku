# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.product
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::product::AdvertisementProductInterface;
my $jci_AdvertisementProduct;

class org::allbinary::business::advertisement::product::AdvertisementProduct is java::lang::Object does org::allbinary::business::advertisement::product::AdvertisementProductInterface {
    has $.jf_type is rw = Any;
    has $.jf_link is rw = Any;
    has $.jf_number is rw = 0;
    has $.jf_constraint is rw = Any;

    submethod TWEAK() { $jci_AdvertisementProduct or org::allbinary::business::advertisement::product::AdvertisementProduct.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementProduct;
        $jci_AdvertisementProduct = True;
    }

    method initFields_AdvertisementProduct() {
        self;
    }
    method jinit_AdvertisementProduct_0() {
        self.jinit_Object_0();
        self.initFields_AdvertisementProduct();
        self;
    }
    method getType_0() {
        return $!jf_type;
    }
    method getLink_0() {
        return $!jf_link;
    }
    method getNumber_0() {
        return $!jf_number;
    }
    method getTwoDimensionalConstraint_0() {
        return $!jf_constraint;
    }
}


JR.register('org::allbinary::business::advertisement::product::AdvertisementProduct', org::allbinary::business::advertisement::product::AdvertisementProduct);


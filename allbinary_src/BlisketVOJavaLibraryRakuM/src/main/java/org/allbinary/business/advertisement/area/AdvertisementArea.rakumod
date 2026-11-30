# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.area
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::area::AdvertisementAreaInterface;
my $jci_AdvertisementArea;

class org::allbinary::business::advertisement::area::AdvertisementArea is java::lang::Object does org::allbinary::business::advertisement::area::AdvertisementAreaInterface {
    has $.jf_name is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_description is rw = Any;
    has $.jf_advertisementAreaConstraintsInterface is rw = Any;
    has $.jf_campaign is rw = Any;

    submethod TWEAK() { $jci_AdvertisementArea or org::allbinary::business::advertisement::area::AdvertisementArea.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementArea;
        $jci_AdvertisementArea = True;
    }

    method initFields_AdvertisementArea() {
        self;
    }
    method jinit_AdvertisementArea_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_AdvertisementArea();
        $!jf_name = $hashMap.get_1(JR.c('org::allbinary::business::advertisement::area::AdvertisementAreaData').getInstance_0().jf_NAME);
        $!jf_storeName = $hashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        $!jf_description = $hashMap.get_1(JR.c('org::allbinary::business::advertisement::area::AdvertisementAreaData').getInstance_0().jf_DESCRIPTION);
        my $constraintsDomString = $hashMap.get_1(JR.c('org::allbinary::business::advertisement::area::AdvertisementAreaData').getInstance_0().jf_CONSTRAINTS);
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($constraintsDomString);
        $!jf_advertisementAreaConstraintsInterface = JR.c('org::allbinary::business::advertisement::area::AdvertisementAreaConstraints').new.jinit_AdvertisementAreaConstraints_1($document);
        $!jf_campaign = $hashMap.get_1(JR.c('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData').getInstance_0().jf_NAME);
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getStoreName_0() {
        return $!jf_storeName;
    }
    method getDescription_0() {
        return $!jf_description;
    }
    method getConstraints_0() {
        return $!jf_advertisementAreaConstraintsInterface;
    }
    method getCampaign_0() {
        return $!jf_campaign;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method setStoreName_1($storeName is copy) {
        $!jf_storeName = $storeName;
    }
    method setDescription_1($description is copy) {
        $!jf_description = $description;
    }
    method setConstraints_1($advertisementConstraintsInterface is copy) {
        $!jf_advertisementAreaConstraintsInterface = $!jf_advertisementAreaConstraintsInterface;
    }
    method setCampaign_1($campaign is copy) {
        $!jf_campaign = $campaign;
    }
}


JR.register('org::allbinary::business::advertisement::area::AdvertisementArea', org::allbinary::business::advertisement::area::AdvertisementArea);


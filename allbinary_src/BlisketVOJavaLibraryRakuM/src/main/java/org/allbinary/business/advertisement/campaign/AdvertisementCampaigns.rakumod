# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.campaign
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::campaign::AdvertisementCampaignsInterface;
my $jci_AdvertisementCampaigns;

class org::allbinary::business::advertisement::campaign::AdvertisementCampaigns is java::lang::Object does org::allbinary::business::advertisement::campaign::AdvertisementCampaignsInterface {
    has $.jf_advertisementsVector is rw = Any;

    submethod TWEAK() { $jci_AdvertisementCampaigns or org::allbinary::business::advertisement::campaign::AdvertisementCampaigns.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementCampaigns;
        $jci_AdvertisementCampaigns = True;
    }

    method initFields_AdvertisementCampaigns() {
        self;
    }
    method jinit_AdvertisementCampaigns_1($vector is copy) {
        self.jinit_Object_0();
        self.initFields_AdvertisementCampaigns();
        $!jf_advertisementsVector = $!jf_advertisementsVector;
        self;
    }
    method add_1($advertisementInterface is copy) {
        $!jf_advertisementsVector.add_1($advertisementInterface);
    }
    method get_1($index is copy) {
        return $!jf_advertisementsVector.get_1($index);
    }
    method size_0() {
        return $!jf_advertisementsVector.size_0();
    }
    method isEnabled_0() {
        return True;
    }
    method search_1($advertisementSearchInterface is copy) {
        return Any;
    }
}


JR.register('org::allbinary::business::advertisement::campaign::AdvertisementCampaigns', org::allbinary::business::advertisement::campaign::AdvertisementCampaigns);


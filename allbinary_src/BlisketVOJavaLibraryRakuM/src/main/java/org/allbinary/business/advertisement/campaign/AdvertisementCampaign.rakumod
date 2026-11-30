# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.campaign
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::campaign::AdvertisementCampaignInterface;
my $jci_AdvertisementCampaign;

class org::allbinary::business::advertisement::campaign::AdvertisementCampaign is java::lang::Object does org::allbinary::business::advertisement::campaign::AdvertisementCampaignInterface {
    has $.jf_hashMap is rw = Any;

    submethod TWEAK() { $jci_AdvertisementCampaign or org::allbinary::business::advertisement::campaign::AdvertisementCampaign.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementCampaign;
        $jci_AdvertisementCampaign = True;
    }

    method initFields_AdvertisementCampaign() {
        self;
    }
    method jinit_AdvertisementCampaign_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_AdvertisementCampaign();
        $!jf_hashMap = $hashMap;
        self;
    }
    method getComponent_0() {
        return Any;
    }
    method getName_0() {
        return $!jf_hashMap.get_1(JR.c('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData').getInstance_0().jf_NAME);
    }
    method setComponentName_1($name is copy) {
        $!jf_hashMap.put_2(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME, $name);
    }
    method setName_1($name is copy) {
        $!jf_hashMap.put_2(JR.c('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData').getInstance_0().jf_NAME, $name);
    }
    method search_1($advertisementSearchInterface is copy) {
        return Any;
    }
}


JR.register('org::allbinary::business::advertisement::campaign::AdvertisementCampaign', org::allbinary::business::advertisement::campaign::AdvertisementCampaign);


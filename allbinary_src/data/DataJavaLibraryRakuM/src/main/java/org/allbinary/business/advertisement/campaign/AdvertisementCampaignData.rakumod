# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.campaign
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdvertisementCampaignData;
my $jsf_AdvertisementCampaignData__instance = Any;

class org::allbinary::business::advertisement::campaign::AdvertisementCampaignData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_DESCRIPTION is rw = Any;
    has $.jf_CONFIG is rw = Any;

    submethod TWEAK() { $jci_AdvertisementCampaignData or org::allbinary::business::advertisement::campaign::AdvertisementCampaignData.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementCampaignData;
        $jci_AdvertisementCampaignData = True;
        $jsf_AdvertisementCampaignData__instance = JR.c('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData').new.jinit_AdvertisementCampaignData_0();
    }
    method jsget_instance() is rw { $jci_AdvertisementCampaignData or org::allbinary::business::advertisement::campaign::AdvertisementCampaignData.jclinit; $jsf_AdvertisementCampaignData__instance }

    method initFields_AdvertisementCampaignData() {
        $!jf_NAME = 'ADVERTISEMENTCAMPAIGN_NAME';
        $!jf_DESCRIPTION = 'ADVERTISEMENTCAMPAIGN_DESCRIPTION';
        $!jf_CONFIG = 'ADVERTISEMENTCAMPAIGN_CONFIG';
        self;
    }
    method getInstance_0() {
        $jci_AdvertisementCampaignData or org::allbinary::business::advertisement::campaign::AdvertisementCampaignData.jclinit;
        return $jsf_AdvertisementCampaignData__instance;
    }
    method jinit_AdvertisementCampaignData_0() {
        self.jinit_Object_0();
        self.initFields_AdvertisementCampaignData();
        self;
    }
}


JR.register('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData', org::allbinary::business::advertisement::campaign::AdvertisementCampaignData);


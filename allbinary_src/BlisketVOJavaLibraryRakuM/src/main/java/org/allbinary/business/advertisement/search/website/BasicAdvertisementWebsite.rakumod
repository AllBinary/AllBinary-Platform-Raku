# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.search.website
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::search::website::AdvertisementWebsiteInterface;
my $jci_BasicAdvertisementWebsite;

class org::allbinary::business::advertisement::search::website::BasicAdvertisementWebsite is java::lang::Object does org::allbinary::business::advertisement::search::website::AdvertisementWebsiteInterface {
    has $.jf_websiteId is rw = Any;

    submethod TWEAK() { $jci_BasicAdvertisementWebsite or org::allbinary::business::advertisement::search::website::BasicAdvertisementWebsite.jclinit; }

    method jclinit() {
        return if $jci_BasicAdvertisementWebsite;
        $jci_BasicAdvertisementWebsite = True;
    }

    method initFields_BasicAdvertisementWebsite() {
        self;
    }
    method jinit_BasicAdvertisementWebsite_1($websiteId is copy) {
        self.jinit_Object_0();
        self.initFields_BasicAdvertisementWebsite();
        $!jf_websiteId = $websiteId;
        self;
    }
    method toString_0() {
        return $!jf_websiteId;
    }
}


JR.register('org::allbinary::business::advertisement::search::website::BasicAdvertisementWebsite', org::allbinary::business::advertisement::search::website::BasicAdvertisementWebsite);


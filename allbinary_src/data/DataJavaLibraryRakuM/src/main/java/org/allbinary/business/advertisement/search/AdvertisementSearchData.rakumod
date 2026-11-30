# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.search
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdvertisementSearchData;
my $jsf_AdvertisementSearchData__instance = Any;

class org::allbinary::business::advertisement::search::AdvertisementSearchData is java::lang::Object {
    has $.jf_TITLE is rw = Any;
    has $.jf_PRICE is rw = Any;
    has $.jf_RELEVANCY is rw = Any;
    has $.jf_POPULARITY is rw = Any;

    submethod TWEAK() { $jci_AdvertisementSearchData or org::allbinary::business::advertisement::search::AdvertisementSearchData.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementSearchData;
        $jci_AdvertisementSearchData = True;
        $jsf_AdvertisementSearchData__instance = JR.c('org::allbinary::business::advertisement::search::AdvertisementSearchData').new.jinit_AdvertisementSearchData_0();
    }
    method jsget_instance() is rw { $jci_AdvertisementSearchData or org::allbinary::business::advertisement::search::AdvertisementSearchData.jclinit; $jsf_AdvertisementSearchData__instance }

    method initFields_AdvertisementSearchData() {
        $!jf_TITLE = 'AFFILIATE_TITLE';
        $!jf_PRICE = 'AFFILIATE_PRICE';
        $!jf_RELEVANCY = 'AFFILIATE_RELEVANCY';
        $!jf_POPULARITY = 'AFFILIATE_POPULARITY';
        self;
    }
    method getInstance_0() {
        $jci_AdvertisementSearchData or org::allbinary::business::advertisement::search::AdvertisementSearchData.jclinit;
        return $jsf_AdvertisementSearchData__instance;
    }
    method jinit_AdvertisementSearchData_0() {
        self.jinit_Object_0();
        self.initFields_AdvertisementSearchData();
        self;
    }
}


JR.register('org::allbinary::business::advertisement::search::AdvertisementSearchData', org::allbinary::business::advertisement::search::AdvertisementSearchData);


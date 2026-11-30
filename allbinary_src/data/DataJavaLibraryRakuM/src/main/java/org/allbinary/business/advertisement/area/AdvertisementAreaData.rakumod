# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.area
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdvertisementAreaData;
my $jsf_AdvertisementAreaData__instance = Any;

class org::allbinary::business::advertisement::area::AdvertisementAreaData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_DESCRIPTION is rw = Any;
    has $.jf_CONSTRAINTS is rw = Any;

    submethod TWEAK() { $jci_AdvertisementAreaData or org::allbinary::business::advertisement::area::AdvertisementAreaData.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementAreaData;
        $jci_AdvertisementAreaData = True;
        $jsf_AdvertisementAreaData__instance = JR.c('org::allbinary::business::advertisement::area::AdvertisementAreaData').new.jinit_AdvertisementAreaData_0();
    }
    method jsget_instance() is rw { $jci_AdvertisementAreaData or org::allbinary::business::advertisement::area::AdvertisementAreaData.jclinit; $jsf_AdvertisementAreaData__instance }

    method initFields_AdvertisementAreaData() {
        $!jf_NAME = 'ADVERTISEMENT_NAME';
        $!jf_DESCRIPTION = 'ADVERTISEMENT_DESCRIPTION';
        $!jf_CONSTRAINTS = 'ADVERTISEMENT_CONSTRAINTS';
        self;
    }
    method getInstance_0() {
        $jci_AdvertisementAreaData or org::allbinary::business::advertisement::area::AdvertisementAreaData.jclinit;
        return $jsf_AdvertisementAreaData__instance;
    }
    method jinit_AdvertisementAreaData_0() {
        self.jinit_Object_0();
        self.initFields_AdvertisementAreaData();
        self;
    }
}


JR.register('org::allbinary::business::advertisement::area::AdvertisementAreaData', org::allbinary::business::advertisement::area::AdvertisementAreaData);


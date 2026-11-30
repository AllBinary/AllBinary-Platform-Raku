# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdvertisementData;
my $jsf_AdvertisementData__instance = Any;

class org::allbinary::business::advertisement::AdvertisementData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_DESCRIPTION is rw = Any;

    submethod TWEAK() { $jci_AdvertisementData or org::allbinary::business::advertisement::AdvertisementData.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementData;
        $jci_AdvertisementData = True;
        $jsf_AdvertisementData__instance = JR.c('org::allbinary::business::advertisement::AdvertisementData').new.jinit_AdvertisementData_0();
    }
    method jsget_instance() is rw { $jci_AdvertisementData or org::allbinary::business::advertisement::AdvertisementData.jclinit; $jsf_AdvertisementData__instance }

    method initFields_AdvertisementData() {
        $!jf_NAME = 'ADVERTISEMENT_NAME';
        $!jf_DESCRIPTION = 'ADVERTISEMENT_DESCRIPTION';
        self;
    }
    method getInstance_0() {
        $jci_AdvertisementData or org::allbinary::business::advertisement::AdvertisementData.jclinit;
        return $jsf_AdvertisementData__instance;
    }
    method jinit_AdvertisementData_0() {
        self.jinit_Object_0();
        self.initFields_AdvertisementData();
        self;
    }
}


JR.register('org::allbinary::business::advertisement::AdvertisementData', org::allbinary::business::advertisement::AdvertisementData);


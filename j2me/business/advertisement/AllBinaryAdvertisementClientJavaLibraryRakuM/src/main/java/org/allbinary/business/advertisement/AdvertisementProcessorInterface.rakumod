# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdvertisementProcessorInterface;

class org::allbinary::business::advertisement::AdvertisementProcessorInterface is java::lang::Object {

    submethod TWEAK() { $jci_AdvertisementProcessorInterface or org::allbinary::business::advertisement::AdvertisementProcessorInterface.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementProcessorInterface;
        $jci_AdvertisementProcessorInterface = True;
    }

    method initFields_AdvertisementProcessorInterface() {
        self;
    }

    method jinit_AdvertisementProcessorInterface_0() {
        self.jinit_Object_0();
        self.initFields_AdvertisementProcessorInterface();
        self;
    }
    method process_0() {
    }
    method start_0() {
    }
    method stop_0() {
    }
}


JR.register('org::allbinary::business::advertisement::AdvertisementProcessorInterface', org::allbinary::business::advertisement::AdvertisementProcessorInterface);


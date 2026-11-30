# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.thumbnail
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::image::AdvertisementImageInterface;
my $jci_AdvertisementThumbnailInterface;

role org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnailInterface does org::allbinary::business::advertisement::image::AdvertisementImageInterface {
}

class org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnailInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AdvertisementThumbnailInterface;
        $jci_AdvertisementThumbnailInterface = True;
    }
}


JR.register('org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnailInterface', org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnailInterface);
JR.register('org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnailInterface_jstatics', org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnailInterface_jstatics);


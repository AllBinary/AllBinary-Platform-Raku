# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.thumbnail
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnailInterface;
my $jci_AdvertisementThumbnail;

class org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnail is java::lang::Object does org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnailInterface {
    has $.jf_imageFileName is rw = Any;
    has $.jf_imageUrl is rw = Any;
    has $.jf_constraint is rw = Any;

    submethod TWEAK() { $jci_AdvertisementThumbnail or org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnail.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementThumbnail;
        $jci_AdvertisementThumbnail = True;
    }

    method initFields_AdvertisementThumbnail() {
        self;
    }
    method jinit_AdvertisementThumbnail_0() {
        self.jinit_Object_0();
        self.initFields_AdvertisementThumbnail();
        self;
    }
    method getFileName_0() {
        return $!jf_imageFileName;
    }
    method getUrl_0() {
        return $!jf_imageUrl;
    }
    method getTwoDimensionalConstraint_0() {
        return $!jf_constraint;
    }
}


JR.register('org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnail', org::allbinary::business::advertisement::thumbnail::AdvertisementThumbnail);


# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::image::AdvertisementImageInterface;
my $jci_AdvertisementImage;

class org::allbinary::business::advertisement::image::AdvertisementImage is java::lang::Object does org::allbinary::business::advertisement::image::AdvertisementImageInterface {
    has $.jf_imageFileName is rw = Any;
    has $.jf_imageUrl is rw = Any;
    has $.jf_constraint is rw = Any;

    submethod TWEAK() { $jci_AdvertisementImage or org::allbinary::business::advertisement::image::AdvertisementImage.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementImage;
        $jci_AdvertisementImage = True;
    }

    method initFields_AdvertisementImage() {
        self;
    }
    method jinit_AdvertisementImage_0() {
        self.jinit_Object_0();
        self.initFields_AdvertisementImage();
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


JR.register('org::allbinary::business::advertisement::image::AdvertisementImage', org::allbinary::business::advertisement::image::AdvertisementImage);


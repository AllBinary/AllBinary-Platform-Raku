# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::AdvertisementInterface;
my $jci_Advertisement;

class org::allbinary::business::advertisement::Advertisement is java::lang::Object does org::allbinary::business::advertisement::AdvertisementInterface {
    has $.jf_artist is rw = Any;
    has $.jf_artistLink is rw = Any;
    has $.jf_title is rw = Any;
    has $.jf_dateAdded is rw = Any;
    has $.jf_directory is rw = Any;
    has $.jf_framedLink is rw = Any;
    has $.jf_rank is rw = 0;
    has $.jf_listPrice is rw = Any;
    has $.jf_ourPrice is rw = Any;
    has $.jf_image is rw = Any;
    has $.jf_product is rw = Any;
    has $.jf_thumbnail is rw = Any;
    has $.jf_displayInBrowserContraintsInterface is rw = Any;

    submethod TWEAK() { $jci_Advertisement or org::allbinary::business::advertisement::Advertisement.jclinit; }

    method jclinit() {
        return if $jci_Advertisement;
        $jci_Advertisement = True;
    }

    method initFields_Advertisement() {
        self;
    }
    method jinit_Advertisement_0() {
        self.jinit_Object_0();
        self.initFields_Advertisement();
        $!jf_displayInBrowserContraintsInterface = Any;
        self;
    }
    method getArtist_0() {
        return $!jf_artist;
    }
    method setArtist_1($artist is copy) {
        $!jf_artist = $artist;
    }
    method getArtistLink_0() {
        return $!jf_artistLink;
    }
    method setArtistLink_1($artistLink is copy) {
        $!jf_artistLink = $artistLink;
    }
    method getTitle_0() {
        return $!jf_title;
    }
    method setTitle_1($title is copy) {
        $!jf_title = $title;
    }
    method getDateAdded_0() {
        return $!jf_dateAdded;
    }
    method setDateAdded_1($dateAdded is copy) {
        $!jf_dateAdded = $dateAdded;
    }
    method getDirectory_0() {
        return $!jf_directory;
    }
    method setDirectory_1($directory is copy) {
        $!jf_directory = $directory;
    }
    method getFramedLink_0() {
        return $!jf_framedLink;
    }
    method setFramedLink_1($framedLink is copy) {
        $!jf_framedLink = $framedLink;
    }
    method getListPrice_0() {
        return $!jf_listPrice;
    }
    method setListPrice_1($listPrice is copy) {
        $!jf_listPrice = $listPrice;
    }
    method getOurPrice_0() {
        return $!jf_ourPrice;
    }
    method setOurPrice_1($ourPrice is copy) {
        $!jf_ourPrice = $ourPrice;
    }
    method getRank_0() {
        return $!jf_rank;
    }
    method setRank_1($rank is copy) {
        $!jf_rank = $rank;
    }
    method getImage_0() {
        return $!jf_image;
    }
    method setImage_1($image is copy) {
        $!jf_image = $image;
    }
    method getProduct_0() {
        return $!jf_product;
    }
    method setProduct_1($product is copy) {
        $!jf_product = $product;
    }
    method getThumbnail_0() {
        return $!jf_thumbnail;
    }
    method setThumbnail_1($thumbnail is copy) {
        $!jf_thumbnail = $thumbnail;
    }
    method getDisplayInBrowserContraintsInterface_0() {
        return $!jf_displayInBrowserContraintsInterface;
    }
}


JR.register('org::allbinary::business::advertisement::Advertisement', org::allbinary::business::advertisement::Advertisement);


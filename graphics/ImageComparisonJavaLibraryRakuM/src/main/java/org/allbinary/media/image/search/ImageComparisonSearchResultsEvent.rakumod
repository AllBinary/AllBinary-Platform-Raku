# Generated Code Do Not Modify
# package org.allbinary.media.image.search
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_ImageComparisonSearchResultsEvent;

class org::allbinary::media::image::search::ImageComparisonSearchResultsEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_imageComparisonSearch is rw = Any;

    submethod TWEAK() { $jci_ImageComparisonSearchResultsEvent or org::allbinary::media::image::search::ImageComparisonSearchResultsEvent.jclinit; }

    method jclinit() {
        return if $jci_ImageComparisonSearchResultsEvent;
        $jci_ImageComparisonSearchResultsEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_ImageComparisonSearchResultsEvent() {
        self;
    }
    method jinit_ImageComparisonSearchResultsEvent_2($anyType is copy, $imageComparisonSearch is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_ImageComparisonSearchResultsEvent();
        self.setImageComparisonSearch_1($imageComparisonSearch);
        self;
    }
    method getImageComparisonSearch_0() {
        return $!jf_imageComparisonSearch;
    }
    method setImageComparisonSearch_1($imageComparisonSearch is copy) {
        $!jf_imageComparisonSearch = $imageComparisonSearch;
    }
}


JR.register('org::allbinary::media::image::search::ImageComparisonSearchResultsEvent', org::allbinary::media::image::search::ImageComparisonSearchResultsEvent);


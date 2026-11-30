# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_ImageComparisonResultsEvent;

class org::allbinary::media::image::comparison::ImageComparisonResultsEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_imageComparisonResult is rw = Any;

    submethod TWEAK() { $jci_ImageComparisonResultsEvent or org::allbinary::media::image::comparison::ImageComparisonResultsEvent.jclinit; }

    method jclinit() {
        return if $jci_ImageComparisonResultsEvent;
        $jci_ImageComparisonResultsEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_ImageComparisonResultsEvent() {
        self;
    }
    method jinit_ImageComparisonResultsEvent_2($anyType is copy, $imageComparisonInfo is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_ImageComparisonResultsEvent();
        self.setImageComparisonResult_1($imageComparisonInfo);
        self;
    }
    method getImageComparisonResult_0() {
        return $!jf_imageComparisonResult;
    }
    method setImageComparisonResult_1($imageComparisonResult is copy) {
        $!jf_imageComparisonResult = $imageComparisonResult;
    }
}


JR.register('org::allbinary::media::image::comparison::ImageComparisonResultsEvent', org::allbinary::media::image::comparison::ImageComparisonResultsEvent);


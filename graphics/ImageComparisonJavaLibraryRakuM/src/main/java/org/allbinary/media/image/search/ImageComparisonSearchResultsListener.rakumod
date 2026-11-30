# Generated Code Do Not Modify
# package org.allbinary.media.image.search
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::BasicEventListenerInterface;
my $jci_ImageComparisonSearchResultsListener;

role org::allbinary::media::image::search::ImageComparisonSearchResultsListener does org::allbinary::logic::util::event::BasicEventListenerInterface {
}

class org::allbinary::media::image::search::ImageComparisonSearchResultsListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ImageComparisonSearchResultsListener;
        $jci_ImageComparisonSearchResultsListener = True;
    }
    
}


JR.register('org::allbinary::media::image::search::ImageComparisonSearchResultsListener', org::allbinary::media::image::search::ImageComparisonSearchResultsListener);
JR.register('org::allbinary::media::image::search::ImageComparisonSearchResultsListener_jstatics', org::allbinary::media::image::search::ImageComparisonSearchResultsListener_jstatics);
#jdeclare: onImageComparisonResultsEvent_1


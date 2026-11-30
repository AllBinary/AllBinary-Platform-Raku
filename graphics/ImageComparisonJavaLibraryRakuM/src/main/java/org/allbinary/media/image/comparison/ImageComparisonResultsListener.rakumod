# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::BasicEventListenerInterface;
my $jci_ImageComparisonResultsListener;

role org::allbinary::media::image::comparison::ImageComparisonResultsListener does org::allbinary::logic::util::event::BasicEventListenerInterface {
}

class org::allbinary::media::image::comparison::ImageComparisonResultsListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ImageComparisonResultsListener;
        $jci_ImageComparisonResultsListener = True;
    }
    
}


JR.register('org::allbinary::media::image::comparison::ImageComparisonResultsListener', org::allbinary::media::image::comparison::ImageComparisonResultsListener);
JR.register('org::allbinary::media::image::comparison::ImageComparisonResultsListener_jstatics', org::allbinary::media::image::comparison::ImageComparisonResultsListener_jstatics);
#jdeclare: onImageComparisonResultsEvent_1


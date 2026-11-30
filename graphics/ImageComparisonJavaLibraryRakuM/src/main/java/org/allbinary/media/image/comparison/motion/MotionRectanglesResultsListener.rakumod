# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::BasicEventListenerInterface;
my $jci_MotionRectanglesResultsListener;

role org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener does org::allbinary::logic::util::event::BasicEventListenerInterface {
}

class org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_MotionRectanglesResultsListener;
        $jci_MotionRectanglesResultsListener = True;
    }
    
}


JR.register('org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener', org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener);
JR.register('org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener_jstatics', org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener_jstatics);
#jdeclare: onMotionRectanglesImageComparisonResultsEvent_1


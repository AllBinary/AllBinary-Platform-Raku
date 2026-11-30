# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_MotionRectanglesResultsEvent;

class org::allbinary::media::image::comparison::motion::MotionRectanglesResultsEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_frame is rw = Any;
    has $.jf_motionRectangles is rw = Any;

    submethod TWEAK() { $jci_MotionRectanglesResultsEvent or org::allbinary::media::image::comparison::motion::MotionRectanglesResultsEvent.jclinit; }

    method jclinit() {
        return if $jci_MotionRectanglesResultsEvent;
        $jci_MotionRectanglesResultsEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_MotionRectanglesResultsEvent() {
        self;
    }
    method jinit_MotionRectanglesResultsEvent_3($anyType is copy, $frame is copy, $motionRectangles is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_MotionRectanglesResultsEvent();
        $!jf_frame = $frame;
        self.setMotionRectangles_1($motionRectangles);
        self;
    }
    method getMotionRectangles_0() {
        return $!jf_motionRectangles;
    }
    method setMotionRectangles_1($motionRectangles is copy) {
        $!jf_motionRectangles = $motionRectangles;
    }
    method getFrame_0() {
        return $!jf_frame;
    }
}


JR.register('org::allbinary::media::image::comparison::motion::MotionRectanglesResultsEvent', org::allbinary::media::image::comparison::motion::MotionRectanglesResultsEvent);


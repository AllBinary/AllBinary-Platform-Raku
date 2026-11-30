# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_CapturedImageWorkerResultsEvent;

class org::allbinary::input::media::image::capture::CapturedImageWorkerResultsEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_frame is rw = Any;
    has $.jf_bufferedImage is rw = Any;

    submethod TWEAK() { $jci_CapturedImageWorkerResultsEvent or org::allbinary::input::media::image::capture::CapturedImageWorkerResultsEvent.jclinit; }

    method jclinit() {
        return if $jci_CapturedImageWorkerResultsEvent;
        $jci_CapturedImageWorkerResultsEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_CapturedImageWorkerResultsEvent() {
        self;
    }
    method jinit_CapturedImageWorkerResultsEvent_3($anyType is copy, $frame is copy, $bufferedImage is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_CapturedImageWorkerResultsEvent();
        $!jf_frame = $frame;
        self.setBufferedImage_1($bufferedImage);
        self;
    }
    method getBufferedImage_0() {
        return $!jf_bufferedImage;
    }
    method setBufferedImage_1($bufferedImage is copy) {
        $!jf_bufferedImage = $bufferedImage;
    }
    method getFrame_0() {
        return $!jf_frame;
    }
}


JR.register('org::allbinary::input::media::image::capture::CapturedImageWorkerResultsEvent', org::allbinary::input::media::image::capture::CapturedImageWorkerResultsEvent);


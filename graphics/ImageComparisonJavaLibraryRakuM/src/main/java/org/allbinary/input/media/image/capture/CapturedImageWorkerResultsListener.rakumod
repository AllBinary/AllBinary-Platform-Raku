# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::BasicEventListenerInterface;
my $jci_CapturedImageWorkerResultsListener;

role org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener does org::allbinary::logic::util::event::BasicEventListenerInterface {
}

class org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CapturedImageWorkerResultsListener;
        $jci_CapturedImageWorkerResultsListener = True;
    }
    
}


JR.register('org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener', org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener);
JR.register('org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener_jstatics', org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener_jstatics);
#jdeclare: onCaptureEvent_1


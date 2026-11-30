# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::RunnableInterface;
need org::allbinary::logic::util::event::handler::BasicEventHandlerInterface;
my $jci_CaptureWorkerInterface;

role org::allbinary::input::media::image::capture::CaptureWorkerInterface does org::allbinary::thread::RunnableInterface does org::allbinary::logic::util::event::handler::BasicEventHandlerInterface {
}

class org::allbinary::input::media::image::capture::CaptureWorkerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CaptureWorkerInterface;
        $jci_CaptureWorkerInterface = True;
    }
}


JR.register('org::allbinary::input::media::image::capture::CaptureWorkerInterface', org::allbinary::input::media::image::capture::CaptureWorkerInterface);
JR.register('org::allbinary::input::media::image::capture::CaptureWorkerInterface_jstatics', org::allbinary::input::media::image::capture::CaptureWorkerInterface_jstatics);


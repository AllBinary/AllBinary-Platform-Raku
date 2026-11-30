# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
use v6.d;
need JR;
need java::lang::Object;
my $jci_ProcessingFrameIndexFactory;
my $jsf_ProcessingFrameIndexFactory__currentFrame = 0;

class org::allbinary::input::media::image::capture::ProcessingFrameIndexFactory is java::lang::Object {

    submethod TWEAK() { $jci_ProcessingFrameIndexFactory or org::allbinary::input::media::image::capture::ProcessingFrameIndexFactory.jclinit; }

    method jclinit() {
        return if $jci_ProcessingFrameIndexFactory;
        $jci_ProcessingFrameIndexFactory = True;
    }
    method jsget_currentFrame() is rw { $jci_ProcessingFrameIndexFactory or org::allbinary::input::media::image::capture::ProcessingFrameIndexFactory.jclinit; $jsf_ProcessingFrameIndexFactory__currentFrame }

    method initFields_ProcessingFrameIndexFactory() {
        self;
    }
    method jinit_ProcessingFrameIndexFactory_0() {
        self.jinit_Object_0();
        self.initFields_ProcessingFrameIndexFactory();
        self;
    }
    method next_0() {
        $jci_ProcessingFrameIndexFactory or org::allbinary::input::media::image::capture::ProcessingFrameIndexFactory.jclinit;
        return JR.postInc('LONG', $jsf_ProcessingFrameIndexFactory__currentFrame, 1);
    }
}


JR.register('org::allbinary::input::media::image::capture::ProcessingFrameIndexFactory', org::allbinary::input::media::image::capture::ProcessingFrameIndexFactory);


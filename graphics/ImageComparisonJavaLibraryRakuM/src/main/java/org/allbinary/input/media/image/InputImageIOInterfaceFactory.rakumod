# Generated Code Do Not Modify
# package org.allbinary.input.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputImageIOInterfaceFactory;

class org::allbinary::input::media::image::InputImageIOInterfaceFactory is java::lang::Object {

    submethod TWEAK() { $jci_InputImageIOInterfaceFactory or org::allbinary::input::media::image::InputImageIOInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_InputImageIOInterfaceFactory;
        $jci_InputImageIOInterfaceFactory = True;
    }

    method initFields_InputImageIOInterfaceFactory() {
        self;
    }
    method jinit_InputImageIOInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_InputImageIOInterfaceFactory();
        self;
    }
    method getInstance_1($imageType is copy) {
        $jci_InputImageIOInterfaceFactory or org::allbinary::input::media::image::InputImageIOInterfaceFactory.jclinit;
        if ((JR.same($imageType, JR.c('org::allbinary::input::media::image::InputImageType').jsget_CAPTURE))) {
            return JR.c('org::allbinary::input::media::image::capture::CapturedImageInputOutput').new.jinit_CapturedImageInputOutput_0();
        } elsif ((JR.same($imageType, JR.c('org::allbinary::input::media::image::InputImageType').jsget_COMPARISON))) {
            return JR.c('org::allbinary::media::image::comparison::ComparisonImageInputOutput').new.jinit_ComparisonImageInputOutput_0();
        } elsif ((JR.same($imageType, JR.c('org::allbinary::input::media::image::InputImageType').jsget_MOTION))) {
            return JR.c('org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput').new.jinit_MotionRectanglesImageInputOutput_0();
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No ImageIOInterface for: ') ~ JR.s($imageType.toString_0()))));
        }
    }
}


JR.register('org::allbinary::input::media::image::InputImageIOInterfaceFactory', org::allbinary::input::media::image::InputImageIOInterfaceFactory);


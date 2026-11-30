# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
my $jci_TestInputAutomationWorker;

class org::allbinary::input::automation::module::TestInputAutomationWorker is java::lang::Object {
    has $.jf_captureWorker is rw = Any;
    has $.jf_imageComparisonWorker is rw = Any;
    has $.jf_motionRectanglesWorker is rw = Any;
    has $.jf_changedPixelsImageComparisonResultsWorker is rw = Any;
    has $.jf_saveMotionRectanglesAsImagesWorker is rw = Any;
    has $.jf_moveMouseToFirstMotionRectanglesResultsWorker is rw = Any;

    submethod TWEAK() { $jci_TestInputAutomationWorker or org::allbinary::input::automation::module::TestInputAutomationWorker.jclinit; }

    method jclinit() {
        return if $jci_TestInputAutomationWorker;
        $jci_TestInputAutomationWorker = True;
    }

    method initFields_TestInputAutomationWorker() {
        self;
    }
    method jinit_TestInputAutomationWorker_0() {
        self.jinit_Object_0();
        self.initFields_TestInputAutomationWorker();
        $!jf_captureWorker = JR.c('org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker').new.jinit_ScreenCaptureImagesWorker_0();
        $!jf_changedPixelsImageComparisonResultsWorker = JR.c('org::allbinary::media::image::comparison::SaveImageComparisonWorker').new.jinit_SaveImageComparisonWorker_0();
        $!jf_saveMotionRectanglesAsImagesWorker = JR.c('org::allbinary::media::image::comparison::motion::SaveMotionRectanglesResultsWorker').new.jinit_SaveMotionRectanglesResultsWorker_0();
        $!jf_moveMouseToFirstMotionRectanglesResultsWorker = JR.c('org::allbinary::media::image::comparison::motion::TestInputForMotionRectanglesResultsWorker').new.jinit_TestInputForMotionRectanglesResultsWorker_0();
        $!jf_motionRectanglesWorker.addListenerInterface_1($!jf_saveMotionRectanglesAsImagesWorker);
        $!jf_motionRectanglesWorker.addListenerInterface_1($!jf_moveMouseToFirstMotionRectanglesResultsWorker);
        $!jf_imageComparisonWorker.addListenerInterface_1($!jf_changedPixelsImageComparisonResultsWorker);
        $!jf_imageComparisonWorker.addListenerInterface_1($!jf_motionRectanglesWorker);
        $!jf_captureWorker.addListenerInterface_1($!jf_imageComparisonWorker);
        self;
    }
}


JR.register('org::allbinary::input::automation::module::TestInputAutomationWorker', org::allbinary::input::automation::module::TestInputAutomationWorker);


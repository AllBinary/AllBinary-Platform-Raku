# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericProfileCaptureWorkerFactory;

class org::allbinary::input::automation::module::generic::GenericProfileCaptureWorkerFactory is java::lang::Object {

    submethod TWEAK() { $jci_GenericProfileCaptureWorkerFactory or org::allbinary::input::automation::module::generic::GenericProfileCaptureWorkerFactory.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileCaptureWorkerFactory;
        $jci_GenericProfileCaptureWorkerFactory = True;
    }

    method initFields_GenericProfileCaptureWorkerFactory() {
        self;
    }
    method jinit_GenericProfileCaptureWorkerFactory_0() {
        self.jinit_Object_0();
        self.initFields_GenericProfileCaptureWorkerFactory();
        self;
    }
    method getInstance_1($genericProfile is copy) {
        $jci_GenericProfileCaptureWorkerFactory or org::allbinary::input::automation::module::generic::GenericProfileCaptureWorkerFactory.jclinit;
        my $vector = $genericProfile.getGenericProfileDataWorkerTypeVector_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $genericProfileDataWorkerType = $vector.get_1($index);
            if ((JR.same($genericProfileDataWorkerType, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_SCREEN_CAPTURE))) {
                return JR.c('org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker').new.jinit_ScreenCaptureImagesWorker_0();
            } elsif ((JR.same($genericProfileDataWorkerType, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_SAVED_CAPTURE))) {
                return JR.c('org::allbinary::input::automation::module::generic::SavedCaptureImagesWorker').new.jinit_SavedCaptureImagesWorker_1($genericProfileDataWorkerType);
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No CaptureWorkerInterface specified in GenericProfile'));
    }
}


JR.register('org::allbinary::input::automation::module::generic::GenericProfileCaptureWorkerFactory', org::allbinary::input::automation::module::generic::GenericProfileCaptureWorkerFactory);


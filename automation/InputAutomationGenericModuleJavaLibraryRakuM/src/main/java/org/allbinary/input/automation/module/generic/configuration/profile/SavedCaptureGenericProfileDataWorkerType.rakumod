# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType;
my $jci_SavedCaptureGenericProfileDataWorkerType;
my $jsf_SavedCaptureGenericProfileDataWorkerType__SAVED_CAPTURE = Any;

class org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType is org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType {
    has $.jf_path is rw = Any;
    has $.jf_lastFrame is rw = 0;

    submethod TWEAK() { $jci_SavedCaptureGenericProfileDataWorkerType or org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType.jclinit; }

    method jclinit() {
        return if $jci_SavedCaptureGenericProfileDataWorkerType;
        $jci_SavedCaptureGenericProfileDataWorkerType = True;
        org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType.jclinit;
        $jsf_SavedCaptureGenericProfileDataWorkerType__SAVED_CAPTURE = JR.c('org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType').new.jinit_SavedCaptureGenericProfileDataWorkerType_3((JR.s('Saved ') ~ JR.s(JR.c('org::allbinary::input::media::image::InputImageType').jsget_CAPTURE.getName_0())), "c:\\share\\captures\\2\\", 100);
    }
    method jsget_SAVED_CAPTURE() is rw { $jci_SavedCaptureGenericProfileDataWorkerType or org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType.jclinit; $jsf_SavedCaptureGenericProfileDataWorkerType__SAVED_CAPTURE }

    method initFields_SavedCaptureGenericProfileDataWorkerType() {
        self;
    }
    method jinit_SavedCaptureGenericProfileDataWorkerType_3($name is copy, $path is copy, $lastFrame is copy) {
        self.jinit_GenericProfileDataWorkerType_1($name);
        self.initFields_SavedCaptureGenericProfileDataWorkerType();
        self.setPath_1($path);
        self.setLastFrame_1($lastFrame);
        self;
    }
    method getPath_0() {
        return $!jf_path;
    }
    method setPath_1($path is copy) {
        $!jf_path = $path;
    }
    method getLastFrame_0() {
        return $!jf_lastFrame;
    }
    method setLastFrame_1($lastFrame is copy) {
        $!jf_lastFrame = $lastFrame;
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType', org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType);


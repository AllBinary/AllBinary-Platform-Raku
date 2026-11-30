# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.test
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::AbstractInputAutomationWorker;
my $jci_TestInputAutomationCaptureWorker;

class org::allbinary::input::automation::module::game::test::TestInputAutomationCaptureWorker is org::allbinary::input::automation::module::AbstractInputAutomationWorker {
    has $.jf_logUtil is rw = Any;
    has $.jf_genericProfileActions is rw = Any;
    has $.jf_MESSAGE is rw = Any;
    has $.jf_PROCESS_DATA_WORKER_RESULTS is rw = Any;
    has $.jf_IMAGE_AVAILABLE_SO_PROCESSING is rw = Any;
    has $.jf_IMAGE_NOT_AVAILABLE is rw = Any;

    submethod TWEAK() { $jci_TestInputAutomationCaptureWorker or org::allbinary::input::automation::module::game::test::TestInputAutomationCaptureWorker.jclinit; }

    method jclinit() {
        return if $jci_TestInputAutomationCaptureWorker;
        $jci_TestInputAutomationCaptureWorker = True;
        org::allbinary::input::automation::module::AbstractInputAutomationWorker.jclinit;
    }

    method initFields_TestInputAutomationCaptureWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_MESSAGE = 'GenericInputAutomationCaptureWorker';
        $!jf_PROCESS_DATA_WORKER_RESULTS = 'processDataWorkerResults';
        $!jf_IMAGE_AVAILABLE_SO_PROCESSING = 'Image Available so processing';
        $!jf_IMAGE_NOT_AVAILABLE = 'Image Not Available';
        self;
    }
    method jinit_TestInputAutomationCaptureWorker_4($inputAutomationActionInterface is copy, $genericProfileActions is copy, $imageComparatorConstraintsInterface is copy, $motionRectangleConstraintsInterface is copy) {
        self.jinit_AbstractInputAutomationWorker_1($inputAutomationActionInterface);
        self.initFields_TestInputAutomationCaptureWorker();
        $!jf_logUtil.putF_3($!jf_MESSAGE, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        self.setGenericProfileActions_1($genericProfileActions);
        self;
    }
    method processDataWorkerResults_0() {
        my $cacheInterface = JR.c('org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton').getInstance_0();
        if (($cacheInterface.keySet_0().size_0() > 0)) {
            $!jf_logUtil.putF_3($!jf_IMAGE_AVAILABLE_SO_PROCESSING, self, $!jf_PROCESS_DATA_WORKER_RESULTS);
            my $anyType = $cacheInterface.keySet_0().toArray_0()[0];
            my $hashMap = self.getGenericProfileActions_0().getHashMap_0();
            my $set = $hashMap.keySet_0();
            my $actionNameArray = $set.toArray_0();
            my $size = $actionNameArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $actionNameString = $actionNameArray[$index];
                my $genericProfileAction = $hashMap.get_1($actionNameString);
                my $genericProfileActionScript = $genericProfileAction.getGenericProfileActionScript_0();
                my $vector = $genericProfileActionScript.getProfileActionConditionInterfaceVector_0();
            }
            }
            $cacheInterface.get_1($anyType);
        } else {
            $!jf_logUtil.putF_3($!jf_IMAGE_NOT_AVAILABLE, self, $!jf_PROCESS_DATA_WORKER_RESULTS);
        }
    }
    method process_0() {
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_PROCESS);
        self.startDataWorkers_0();
        self.processDataWorkerResults_0();
    }
    method getGenericProfileActions_0() {
        return $!jf_genericProfileActions;
    }
    method setGenericProfileActions_1($genericProfileActions is copy) {
        $!jf_genericProfileActions = $genericProfileActions;
    }
}


JR.register('org::allbinary::input::automation::module::game::test::TestInputAutomationCaptureWorker', org::allbinary::input::automation::module::game::test::TestInputAutomationCaptureWorker);


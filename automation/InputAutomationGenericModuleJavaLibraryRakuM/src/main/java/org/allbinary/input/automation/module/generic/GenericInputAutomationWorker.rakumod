# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::AbstractInputAutomationWorker;
my $jci_GenericInputAutomationWorker;

class org::allbinary::input::automation::module::generic::GenericInputAutomationWorker is org::allbinary::input::automation::module::AbstractInputAutomationWorker {
    has $.jf_logUtil is rw = Any;
    has $.jf_PROCESS_DATA_WORKER_RESULTS is rw = Any;
    has $.jf_lastFrame is rw = Any;
    has $.jf_frame is rw = Any;
    has $.jf_genericProfile is rw = Any;

    submethod TWEAK() { $jci_GenericInputAutomationWorker or org::allbinary::input::automation::module::generic::GenericInputAutomationWorker.jclinit; }

    method jclinit() {
        return if $jci_GenericInputAutomationWorker;
        $jci_GenericInputAutomationWorker = True;
        org::allbinary::input::automation::module::AbstractInputAutomationWorker.jclinit;
    }

    method initFields_GenericInputAutomationWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_PROCESS_DATA_WORKER_RESULTS = 'processDataWorkerResults';
        $!jf_lastFrame = JR.i32(-1);
        self;
    }
    method jinit_GenericInputAutomationWorker_4($inputAutomationActionInterface is copy, $genericProfile is copy, $motionRectangleConstraintsInterface is copy, $imageComparatorConstraintsInterface is copy) {
        self.jinit_AbstractInputAutomationWorker_1($inputAutomationActionInterface);
        self.initFields_GenericInputAutomationWorker();
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        self.setCaptureWorker_1(JR.c('org::allbinary::input::automation::module::generic::GenericProfileCaptureWorkerFactory').getInstance_1($genericProfile));
        self.setInputAutomationActionInterface_1($inputAutomationActionInterface);
        self.setImageComparisonWorker_1(JR.c('org::allbinary::media::image::comparison::ImageComparisonWorker').new.jinit_ImageComparisonWorker_1($imageComparatorConstraintsInterface));
        self.setMotionRectanglesWorker_1(JR.c('org::allbinary::media::image::comparison::motion::MotionRectanglesWorker').new.jinit_MotionRectanglesWorker_1($motionRectangleConstraintsInterface));
        self.setGenericProfile_1($genericProfile);
        my $vector = self.getGenericProfile_0().getGenericProfileDataWorkerTypeVector_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $genericProfileDataWorkerType = $vector.get_1($index);
            $!jf_logUtil.putF_3((JR.s('Adding Listener: ') ~ JR.str($genericProfileDataWorkerType)), self, self.jf_commonStrings.jf_CONSTRUCTOR);
            if ((JR.same($genericProfileDataWorkerType, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_COMPARISON))) {
                self.getCaptureWorker_0().addListenerInterface_1(self.getImageComparisonWorker_0());
            } elsif ((JR.same($genericProfileDataWorkerType, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').jsget_MOTION))) {
                self.getImageComparisonWorker_0().addListenerInterface_1(self.getMotionRectanglesWorker_0());
            }
        }
        }
        self;
    }
    method processDataWorkerResults_0() {
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, $!jf_PROCESS_DATA_WORKER_RESULTS);
        self.waitForDataWorkers_0();
        my $cacheInterface = JR.c('org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton').getInstance_0();
        my $keyArray = $cacheInterface.keySet_0().toArray_0();
        if (($keyArray.elems > 0)) {
            $!jf_logUtil.putF_3('Image Available', self, $!jf_PROCESS_DATA_WORKER_RESULTS);
            self.setFrame_1($keyArray[JR.i32($keyArray.elems - 1)]);
            if ((self.getFrame_0() > $!jf_lastFrame)) {
                $!jf_logUtil.putF_3((JR.s('Processing new frame: ') ~ JR.str(self.getFrame_0())), self, $!jf_PROCESS_DATA_WORKER_RESULTS);
                my $hashMap = self.getGenericProfile_0().getGenericProfileActions_0().getHashMap_0();
                my $set = $hashMap.keySet_0();
                $!jf_logUtil.putF_3((JR.s((JR.s('Processing ') ~ JR.str($set.size_0()))) ~ JR.s('Actions')), self, $!jf_PROCESS_DATA_WORKER_RESULTS);
                my $actionNameArray = $set.toArray_0();
                my $size = $actionNameArray.elems;
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $actionNameString = $actionNameArray[$index];
                    $!jf_logUtil.putF_3((JR.s('Processing Action: ') ~ JR.s($actionNameString)), self, $!jf_PROCESS_DATA_WORKER_RESULTS);
                    my $genericProfileAction = $hashMap.get_1($actionNameString);
                    my $genericProfileActionScript = $genericProfileAction.getGenericProfileActionScript_0();
                    my $vector = $genericProfileActionScript.getProfileActionConditionInterfaceVector_0();
                    JR.c('org::allbinary::input::automation::module::generic::CaptureWorkerUtil').processProfileActionConditions_2($vector, self.getFrame_0());
                }
                }
                $!jf_lastFrame = self.getFrame_0();
            }
        } else {
            $!jf_logUtil.putF_3('Image Not Available', self, $!jf_PROCESS_DATA_WORKER_RESULTS);
        }
    }
    method process_0() {
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_PROCESS);
        self.startDataWorkers_0();
        self.processDataWorkerResults_0();
    }
    method getGenericProfile_0() {
        return $!jf_genericProfile;
    }
    method setGenericProfile_1($genericProfile is copy) {
        $!jf_genericProfile = $genericProfile;
    }
    method getFrame_0() {
        return $!jf_frame;
    }
    method setFrame_1($frame is copy) {
        $!jf_frame = $frame;
    }
}


JR.register('org::allbinary::input::automation::module::generic::GenericInputAutomationWorker', org::allbinary::input::automation::module::generic::GenericInputAutomationWorker);


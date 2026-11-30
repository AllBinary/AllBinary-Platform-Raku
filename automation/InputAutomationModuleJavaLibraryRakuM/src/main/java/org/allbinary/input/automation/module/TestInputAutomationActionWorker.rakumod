# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::AbstractInputAutomationWorker;
my $jci_TestInputAutomationActionWorker;

class org::allbinary::input::automation::module::TestInputAutomationActionWorker is org::allbinary::input::automation::module::AbstractInputAutomationWorker {
    has $.jf_logUtil is rw = Any;
    has $.jf_sleep is rw = 0;

    submethod TWEAK() { $jci_TestInputAutomationActionWorker or org::allbinary::input::automation::module::TestInputAutomationActionWorker.jclinit; }

    method jclinit() {
        return if $jci_TestInputAutomationActionWorker;
        $jci_TestInputAutomationActionWorker = True;
        org::allbinary::input::automation::module::AbstractInputAutomationWorker.jclinit;
    }

    method initFields_TestInputAutomationActionWorker() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TestInputAutomationActionWorker_4($sleep is copy, $inputAutomationActionInterface is copy, $imageComparatorConstraintsInterface is copy, $motionRectangleConstraintsInterface is copy) {
        self.jinit_AbstractInputAutomationWorker_1($inputAutomationActionInterface);
        self.initFields_TestInputAutomationActionWorker();
        $!jf_logUtil.putF_3('BasicTestAttackWorder', self, self.jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_sleep = $sleep;
        self;
    }
    method processBetweenWorkers_0() {
        JR.c('java::lang::Thread').sleep_1(2000);
    }
    method process_0() {
        $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_PROCESS);
        my $hashtable = JR.c('org::allbinary::input::automation::robot::InputRobotFactory').getInstance_0().get_0();
        my $set = $hashtable.keySet_0();
        my $inputTypeNameArray = $set.toArray_0();
        my $size = $inputTypeNameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $inputTypeNameString = $inputTypeNameArray[$index];
            my $robot = $hashtable.get_1($inputTypeNameString);
            if (($!jf_sleep > 0)) {
                JR.c('java::lang::Thread').sleep_1($!jf_sleep);
            }
        }
        }
    }
}


JR.register('org::allbinary::input::automation::module::TestInputAutomationActionWorker', org::allbinary::input::automation::module::TestInputAutomationActionWorker);


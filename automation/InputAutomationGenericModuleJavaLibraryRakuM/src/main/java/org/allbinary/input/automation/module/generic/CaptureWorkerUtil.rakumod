# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
use v6.d;
need JR;
need java::lang::Object;
my $jci_CaptureWorkerUtil;

class org::allbinary::input::automation::module::generic::CaptureWorkerUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CaptureWorkerUtil or org::allbinary::input::automation::module::generic::CaptureWorkerUtil.jclinit; }

    method jclinit() {
        return if $jci_CaptureWorkerUtil;
        $jci_CaptureWorkerUtil = True;
    }

    method initFields_CaptureWorkerUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CaptureWorkerUtil_0() {
        self.jinit_Object_0();
        self.initFields_CaptureWorkerUtil();
        self;
    }
    method processProfileActionConditions_2($vector is copy, $frame is copy) {
        $jci_CaptureWorkerUtil or org::allbinary::input::automation::module::generic::CaptureWorkerUtil.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $logUtil.putF_3($commonStrings.jf_START, 'CaptureWorkerUtil', 'processProfileActionConditions');
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $profileActionConditionInterface = $vector.get_1($index);
            if ($profileActionConditionInterface.shouldProcess_1($frame)) {
                $profileActionConditionInterface.process_1($frame);
            } else {
            }
        }
        }
    }
}


JR.register('org::allbinary::input::automation::module::generic::CaptureWorkerUtil', org::allbinary::input::automation::module::generic::CaptureWorkerUtil);


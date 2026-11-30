# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_MouseInputAutomationProcessor;

class org::allbinary::input::automation::actions::script::condition::processors::input::MouseInputAutomationProcessor is java::lang::Object {

    submethod TWEAK() { $jci_MouseInputAutomationProcessor or org::allbinary::input::automation::actions::script::condition::processors::input::MouseInputAutomationProcessor.jclinit; }

    method jclinit() {
        return if $jci_MouseInputAutomationProcessor;
        $jci_MouseInputAutomationProcessor = True;
    }

    method initFields_MouseInputAutomationProcessor() {
        self;
    }
    method jinit_MouseInputAutomationProcessor_0() {
        self.jinit_Object_0();
        self.initFields_MouseInputAutomationProcessor();
        self;
    }
    method process_1($mouseActionScriptInputInterface is copy) {
        $jci_MouseInputAutomationProcessor or org::allbinary::input::automation::actions::script::condition::processors::input::MouseInputAutomationProcessor.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Start - Processing Mouse Input at: ').append_1($mouseActionScriptInputInterface.getPoint_0().toString_0()).append_1(' clicks: ').appendint_1($mouseActionScriptInputInterface.getButtonClicks_0()).toString_0(), 'MouseInputAutomationProcessor', $commonStrings.jf_PROCESS);
        my $inputRobotInterface = $mouseActionScriptInputInterface.getInputRobotInterface_0();
        if ((($mouseActionScriptInputInterface.getPoint_0().jf_x != JR.i32(-1)) && ($mouseActionScriptInputInterface.getPoint_0().jf_y != JR.i32(-1)))) {
            $inputRobotInterface.mouseMove_1($mouseActionScriptInputInterface.getPoint_0());
        }
        JR.c('java::lang::Thread').sleep_1($mouseActionScriptInputInterface.getTime_0());
        if (($mouseActionScriptInputInterface.getButtonClicks_0() != 0)) {
            $inputRobotInterface.mousePress_1($mouseActionScriptInputInterface.getButtonClicks_0());
            JR.c('java::lang::Thread').sleep_1($mouseActionScriptInputInterface.getTime_0());
            $inputRobotInterface.mouseRelease_1($mouseActionScriptInputInterface.getButtonClicks_0());
        }
        JR.c('java::lang::Thread').sleep_1($mouseActionScriptInputInterface.getTime_0());
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::MouseInputAutomationProcessor', org::allbinary::input::automation::actions::script::condition::processors::input::MouseInputAutomationProcessor);


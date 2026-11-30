# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_KeyboardInputAutomationProcessor;

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardInputAutomationProcessor is java::lang::Object {

    submethod TWEAK() { $jci_KeyboardInputAutomationProcessor or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardInputAutomationProcessor.jclinit; }

    method jclinit() {
        return if $jci_KeyboardInputAutomationProcessor;
        $jci_KeyboardInputAutomationProcessor = True;
    }

    method initFields_KeyboardInputAutomationProcessor() {
        self;
    }
    method jinit_KeyboardInputAutomationProcessor_0() {
        self.jinit_Object_0();
        self.initFields_KeyboardInputAutomationProcessor();
        self;
    }
    method process_1($keyActionScriptInputInterface is copy) {
        $jci_KeyboardInputAutomationProcessor or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardInputAutomationProcessor.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START) ~ JR.s($keyActionScriptInputInterface.toString_0())), 'KeyInputAutomationProcessor', $commonStrings.jf_PROCESS);
        my $inputRobotInterface = $keyActionScriptInputInterface.getInputRobotInterface_0();
        my $integer = $keyActionScriptInputInterface.getKeyArray_0();
        if (($keyActionScriptInputInterface.getDelayBetweenKeys_0() == 0)) {
            {
                my $index = 0;
                loop (; ($index < $keyActionScriptInputInterface.getKeyArray_0().elems); JR.inc('INT', $index, 1)) {
                if ($keyActionScriptInputInterface.isPress_0()) {
                    $inputRobotInterface.keyPress_1($integer[$index]);
                }
            }
            }
            JR.c('java::lang::Thread').sleep_1($keyActionScriptInputInterface.getTime_0());
            {
                my $index = JR.i32($keyActionScriptInputInterface.getKeyArray_0().elems - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                if ($keyActionScriptInputInterface.isRelease_0()) {
                    $inputRobotInterface.keyRelease_1($integer[$index]);
                }
            }
            }
        } else {
            {
                my $index = 0;
                loop (; ($index < $keyActionScriptInputInterface.getKeyArray_0().elems); JR.inc('INT', $index, 1)) {
                if ($keyActionScriptInputInterface.isPress_0()) {
                    $inputRobotInterface.keyPress_1($integer[$index]);
                }
                JR.c('java::lang::Thread').sleep_1($keyActionScriptInputInterface.getTime_0());
                if ($keyActionScriptInputInterface.isRelease_0()) {
                    $inputRobotInterface.keyRelease_1($integer[$index]);
                }
                my $timeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1($keyActionScriptInputInterface.getDelayBetweenKeys_0());
                my $toLong = 0;
                while (((!$timeHelper.isTimeTNT_0()) || ($toLong > 6000))) {
                    JR.inc('INT', $toLong, 1);
                    JR.c('java::lang::Thread').sleep_1(50);
                }
            }
            }
        }
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardInputAutomationProcessor', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardInputAutomationProcessor);


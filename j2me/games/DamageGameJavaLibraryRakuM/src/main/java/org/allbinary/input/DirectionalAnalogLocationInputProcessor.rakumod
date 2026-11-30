# Generated Code Do Not Modify
# package org.allbinary.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::motion::AnalogLocationInputProcessor;
need org::allbinary::game::input::GameKeyEventSourceInterface;
my $jci_DirectionalAnalogLocationInputProcessor;

class org::allbinary::input::DirectionalAnalogLocationInputProcessor is org::allbinary::android::input::motion::AnalogLocationInputProcessor does org::allbinary::game::input::GameKeyEventSourceInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_inputProcessorArray is rw = Any;
    has $.jf_gameKeyFactory is rw = Any;
    has $.jf_leftGameKeyEvent is rw = Any;
    has $.jf_rightGameKeyEvent is rw = Any;
    has $.jf_upGameKeyEvent is rw = Any;
    has $.jf_downGameKeyEvent is rw = Any;
    has $.jf_leftTriggerGameKeyEvent is rw = Any;
    has $.jf_rightTriggerGameKeyEvent is rw = Any;

    submethod TWEAK() { $jci_DirectionalAnalogLocationInputProcessor or org::allbinary::input::DirectionalAnalogLocationInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_DirectionalAnalogLocationInputProcessor;
        $jci_DirectionalAnalogLocationInputProcessor = True;
        org::allbinary::android::input::motion::AnalogLocationInputProcessor.jclinit;
    }

    method initFields_DirectionalAnalogLocationInputProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_gameKeyFactory = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0();
        $!jf_leftGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE;
        $!jf_rightGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE;
        $!jf_upGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE;
        $!jf_downGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE;
        $!jf_leftTriggerGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE;
        $!jf_rightTriggerGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE;
        self;
    }
    method jinit_DirectionalAnalogLocationInputProcessor_1($inputProcessorArray is copy) {
        self.jinit_AnalogLocationInputProcessor_0();
        self.initFields_DirectionalAnalogLocationInputProcessor();
        $!jf_inputProcessorArray = $inputProcessorArray;
        {
            $!jf_leftGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0().getInstanceForInput_2(self, $!jf_gameKeyFactory.jf_LEFT);
            $!jf_rightGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0().getInstanceForInput_2(self, $!jf_gameKeyFactory.jf_RIGHT);
            $!jf_upGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0().getInstanceForInput_2(self, $!jf_gameKeyFactory.jf_UP);
            $!jf_downGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0().getInstanceForInput_2(self, $!jf_gameKeyFactory.jf_DOWN);
            $!jf_leftTriggerGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0().getInstanceForInput_2(self, $!jf_gameKeyFactory.jf_KEY_NUM0);
            $!jf_rightTriggerGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0().getInstanceForInput_2(self, $!jf_gameKeyFactory.jf_KEY_NUM5);
            CATCH { default {
                my $jcaughtN70163 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70163, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70163;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN70163);
                }
            } }
        }
        self;
    }
    method process_2($allbinaryLayerManager is copy, $analogLocationInput is copy) {
        {
            my $customGPoint = Any;
            $customGPoint = $analogLocationInput.getCustomGPoint_0();
            my $x = $customGPoint.getX_0();
            my $y = $customGPoint.getY_0();
            my $leftTrigger = $analogLocationInput.getLeftTrigger_0();
            my $rightTrigger = $analogLocationInput.getRightTrigger_0();
            if (($x < 0)) {
                $!jf_inputProcessorArray[$!jf_leftGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $!jf_leftGameKeyEvent, $x);
            } elsif (($x > 0)) {
                $!jf_inputProcessorArray[$!jf_rightGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $!jf_rightGameKeyEvent, $x);
            }
            if (($y < 0)) {
                $!jf_inputProcessorArray[$!jf_downGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $!jf_downGameKeyEvent, $y);
            } elsif (($y > 0)) {
                $!jf_inputProcessorArray[$!jf_upGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $!jf_upGameKeyEvent, $y);
            }
            if (($leftTrigger > 0)) {
                $!jf_inputProcessorArray[$!jf_leftTriggerGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $!jf_leftTriggerGameKeyEvent, $leftTrigger);
            }
            if (($rightTrigger > 0)) {
                $!jf_inputProcessorArray[$!jf_rightTriggerGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $!jf_rightTriggerGameKeyEvent, $rightTrigger);
            }
            CATCH { default {
                my $jcaughtN70785 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70785, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70785;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4('Unable to process analog input', self, $commonStrings.jf_PROCESS, $e);
                } else {
                    JR.throw($jcaughtN70785);
                }
            } }
        }
    }
    method getSourceId_0() {
        return 0;
    }
}


JR.register('org::allbinary::input::DirectionalAnalogLocationInputProcessor', org::allbinary::input::DirectionalAnalogLocationInputProcessor);


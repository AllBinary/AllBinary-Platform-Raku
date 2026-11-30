# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::Input;
need org::allbinary::game::input::GameKeyEventSourceInterface;
my $jci_TouchButtonInput;

class org::allbinary::input::motion::button::TouchButtonInput is org::allbinary::game::input::Input does org::allbinary::game::input::GameKeyEventSourceInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_gameKeyEventFactory is rw = Any;
    has $.jf_TOUCH_BUTTON_SOURCE_ID is rw = 0;
    has $.jf_gameKeyEvent is rw = Any;

    submethod TWEAK() { $jci_TouchButtonInput or org::allbinary::input::motion::button::TouchButtonInput.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonInput;
        $jci_TouchButtonInput = True;
        org::allbinary::game::input::Input.jclinit;
    }

    method initFields_TouchButtonInput() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_gameKeyEventFactory = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0();
        $!jf_TOUCH_BUTTON_SOURCE_ID = $!jf_gameKeyEventFactory.jf_TOUCH_BUTTON_SOURCE_ID;
        $!jf_gameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE;
        self;
    }
    method jinit_TouchButtonInput_2($id is copy, $name is copy) {
        self.jinit_Input_2($id, $name);
        self.initFields_TouchButtonInput();
        my $inputFactory = JR.c('org::allbinary::game::input::InputFactory').getInstance_0();
        $inputFactory.add_2(self.getId_0(), self);
        self;
    }
    method update_1($inputToGameKeyMapping is copy) {
        {
            my $gameKey = $inputToGameKeyMapping.getInstance_1(self.getId_0());
            $!jf_gameKeyEvent = $!jf_gameKeyEventFactory.getInstanceForInput_2(self, $gameKey);
            CATCH { default {
                my $jcaughtN69206 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69206, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69206;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_UPDATE, $e);
                } else {
                    JR.throw($jcaughtN69206);
                }
            } }
        }
    }
    method getSourceId_0() {
        return $!jf_TOUCH_BUTTON_SOURCE_ID;
    }
    method getGameKeyEvent_0() {
        return $!jf_gameKeyEvent;
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonInput', org::allbinary::input::motion::button::TouchButtonInput);


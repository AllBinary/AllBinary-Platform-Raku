# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::InputProcessor;
my $jci_FormInputProcessor;

class org::allbinary::game::displayable::canvas::FormInputProcessor is org::allbinary::game::input::InputProcessor {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_gameKeyEventFactory is rw = Any;
    has $.jf_downKeyEventHandler is rw = Any;
    has $.jf_upGameKeyEventHandler is rw = Any;
    has $.jf_inputFactory is rw = Any;
    has $.jf_platformKeyFactory is rw = Any;
    has $.jf_allBinaryGameCanvas is rw = Any;

    submethod TWEAK() { $jci_FormInputProcessor or org::allbinary::game::displayable::canvas::FormInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_FormInputProcessor;
        $jci_FormInputProcessor = True;
        org::allbinary::game::input::InputProcessor.jclinit;
    }

    method initFields_FormInputProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_gameKeyEventFactory = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0();
        $!jf_downKeyEventHandler = JR.c('org::allbinary::game::input::event::DownKeyEventHandler').getInstance_0();
        $!jf_upGameKeyEventHandler = JR.c('org::allbinary::game::input::event::UpGameKeyEventHandler').getInstance_0();
        $!jf_inputFactory = JR.c('org::allbinary::game::input::InputFactory').getInstance_0();
        $!jf_platformKeyFactory = JR.c('org::allbinary::game::input::PlatformKeyFactory').getInstance_0();
        self;
    }
    method jinit_FormInputProcessor_1($allBinaryGameCanvas is copy) {
        self.jinit_InputProcessor_0();
        self.initFields_FormInputProcessor();
        $!jf_allBinaryGameCanvas = $allBinaryGameCanvas;
        self;
    }
    method keyPressedByDevice_2($keyCode is copy, $deviceId is copy) {
        {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_inputFactory.jf_KEY_CODE_LABEL).appendint_1($keyCode).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_inputFactory.jf_DEVICE_ID_LABEL).appendint_1($deviceId).toString_0(), self, self.jf_gameInputStrings.jf_KEY_PRESSED);
            my $input = $!jf_inputFactory.getInstanceById_1($keyCode);
            my $gameKeyEvent = $!jf_gameKeyEventFactory.getInstanceForInput_2($!jf_allBinaryGameCanvas, $input);
            $!jf_downKeyEventHandler.fireEventForGameKeyEvent_1($gameKeyEvent);
            CATCH { default {
                my $jcaughtN83891 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83891, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83891;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, self.jf_gameInputStrings.jf_ADD_KEY_EVENT, $e);
                } else {
                    JR.throw($jcaughtN83891);
                }
            } }
        }
    }
    method keyReleasedByDevice_3($canvas is copy, $keyCode is copy, $deviceId is copy) {
        {
            my $input = $!jf_inputFactory.getInstanceById_1($keyCode);
            if ($!jf_platformKeyFactory.isEnter_1($input)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_inputFactory.jf_KEY_CODE_LABEL).appendint_1($keyCode).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($!jf_inputFactory.jf_DEVICE_ID_LABEL).appendint_1($deviceId).toString_0(), self, self.jf_gameInputStrings.jf_KEY_RELEASED);
                my $gameKey = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0().jf_KEY_NUM0;
                my $gameKeyEventSourceInterface = $canvas;
                my $gameKeyEvent = $!jf_gameKeyEventFactory.getInstanceForInput_2($gameKeyEventSourceInterface, $gameKey);
                $!jf_upGameKeyEventHandler.fireEvent_1($gameKeyEvent);
                $!jf_upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent);
            }
            CATCH { default {
                my $jcaughtN84458 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84458, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84458;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, self.jf_gameInputStrings.jf_ADD_KEY_EVENT, $e);
                } else {
                    JR.throw($jcaughtN84458);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::FormInputProcessor', org::allbinary::game::displayable::canvas::FormInputProcessor);


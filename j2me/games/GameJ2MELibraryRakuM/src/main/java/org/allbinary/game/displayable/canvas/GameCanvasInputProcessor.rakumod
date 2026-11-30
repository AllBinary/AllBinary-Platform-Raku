# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::InputProcessor;
my $jci_GameCanvasInputProcessor;

class org::allbinary::game::displayable::canvas::GameCanvasInputProcessor is org::allbinary::game::input::InputProcessor {
    has $.jf_logUtil is rw = Any;
    has $.jf_allBinaryGameCanvas is rw = Any;
    has $.jf_downGameKeyEventHandler is rw = Any;
    has $.jf_upGameKeyEventHandler is rw = Any;
    has $.jf_downKeyEventHandler is rw = Any;
    has $.jf_smallIntegerSingletonFactory is rw = Any;
    has $.jf_inputToGameKeyMapping is rw = Any;
    has $.jf_NONE is rw = Any;
    has $.jf_gameKeyEventFactory is rw = Any;

    submethod TWEAK() { $jci_GameCanvasInputProcessor or org::allbinary::game::displayable::canvas::GameCanvasInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_GameCanvasInputProcessor;
        $jci_GameCanvasInputProcessor = True;
        org::allbinary::game::input::InputProcessor.jclinit;
    }

    method initFields_GameCanvasInputProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_downGameKeyEventHandler = JR.c('org::allbinary::game::input::event::DownGameKeyEventHandler').getInstance_0();
        $!jf_upGameKeyEventHandler = JR.c('org::allbinary::game::input::event::UpGameKeyEventHandler').getInstance_0();
        $!jf_downKeyEventHandler = JR.c('org::allbinary::game::input::event::DownKeyEventHandler').getInstance_0();
        $!jf_smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        $!jf_inputToGameKeyMapping = JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0();
        $!jf_NONE = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0().jf_NONE;
        $!jf_gameKeyEventFactory = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0();
        self;
    }
    method jinit_GameCanvasInputProcessor_1($allBinaryGameCanvas is copy) {
        self.jinit_InputProcessor_0();
        self.initFields_GameCanvasInputProcessor();
        $!jf_allBinaryGameCanvas = $allBinaryGameCanvas;
        $!jf_inputToGameKeyMapping.init_1($!jf_allBinaryGameCanvas);
        self;
    }
    method keyPressedByDevice_2($keyCode is copy, $deviceId is copy) {
        {
            my $gameKey = $!jf_inputToGameKeyMapping.getInstanceForCanvas_2($!jf_allBinaryGameCanvas, $keyCode);
            if ((!JR.same($gameKey, $!jf_NONE))) {
                my $gameKeyEvent = $!jf_gameKeyEventFactory.getInstanceForInput_2($!jf_allBinaryGameCanvas, $gameKey);
                $!jf_downGameKeyEventHandler.fireEvent_1($gameKeyEvent);
                $!jf_downGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent);
            } else {
                $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_gameInputStrings.jf_NO_KEY).appendint_1($keyCode).toString_0(), self, self.jf_gameInputStrings.jf_ADD_KEY_EVENT);
            }
            my $keyCodeAsInteger = $!jf_smallIntegerSingletonFactory.getAtNoThrow_1($keyCode);
            $!jf_downKeyEventHandler.fireEventI_1($keyCodeAsInteger);
            $!jf_downKeyEventHandler.getInstanceForDevice_1($deviceId).fireEventI_1($keyCodeAsInteger);
            CATCH { default {
                my $jcaughtN83861 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83861, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83861;
            $!jf_logUtil.put_4('Key Event Error', self, self.jf_gameInputStrings.jf_ADD_KEY_EVENT, $e);
                } else {
                    JR.throw($jcaughtN83861);
                }
            } }
        }
    }
    method keyReleasedByDevice_3($canvas is copy, $keyCode is copy, $deviceId is copy) {
        self.removeGameKeyEvent_4($canvas, $keyCode, $deviceId, False);
    }
    method removeGameKeyEvent_4($canvas is copy, $keyCode is copy, $deviceId is copy, $repeated is copy) {
        {
            my $gameKey = $!jf_inputToGameKeyMapping.getInstanceForCanvas_2($canvas, $keyCode);
            if ((!JR.same($gameKey, $!jf_NONE))) {
                my $gameKeyEventSourceInterface = $canvas;
                my $gameKeyEvent = $!jf_gameKeyEventFactory.getInstanceForInput_2($gameKeyEventSourceInterface, $gameKey);
                $!jf_upGameKeyEventHandler.fireEvent_1($gameKeyEvent);
                $!jf_upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent);
            } else {
                $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_gameInputStrings.jf_NO_KEY).appendint_1($keyCode).toString_0(), self, self.jf_gameInputStrings.jf_REMOVE_KEY_EVENT);
            }
            CATCH { default {
                my $jcaughtN84750 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84750, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84750;
            $!jf_logUtil.put_4('Key Event Error', self, self.jf_gameInputStrings.jf_REMOVE_KEY_EVENT, $e);
                } else {
                    JR.throw($jcaughtN84750);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameCanvasInputProcessor', org::allbinary::game::displayable::canvas::GameCanvasInputProcessor);


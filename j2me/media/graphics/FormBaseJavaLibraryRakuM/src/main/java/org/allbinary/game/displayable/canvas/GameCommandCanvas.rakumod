# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::displayable::MyCanvas;
need org::allbinary::game::displayable::canvas::MenuListener;
need org::allbinary::graphics::displayable::event::DisplayChangeEventListener;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_GameCommandCanvas;
my $jsf_GameCommandCanvas__id = 0;

class org::allbinary::game::displayable::canvas::GameCommandCanvas is org::allbinary::graphics::displayable::MyCanvas does org::allbinary::game::displayable::canvas::MenuListener does org::allbinary::graphics::displayable::event::DisplayChangeEventListener does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_repaintProcessor is rw = Any;
    has $.jf_gameInputStrings is rw = Any;
    has $.jf_foregroundBasicColor is rw = Any;
    has $.jf_backgroundBasicColor is rw = Any;
    has $.jf_inputToGameKeyMapping is rw = Any;
    has $.jf_gameKeyFactory is rw = Any;
    has $.jf_gameKeyEventFactory is rw = Any;
    has $.jf_downGameKeyEventHandler is rw = Any;
    has $.jf_upGameKeyEventHandler is rw = Any;
    has $.jf_repaintBehavior is rw = Any;
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_foregroundColor is rw = 0;
    has $.jf_backgroundColor is rw = 0;
    has $.jf_menuInputProcessor is rw = Any;
    has $.jf_menuPaintable is rw = Any;
    has $.jf_menuForm is rw = Any;
    has $.jf_isSingleKeyRepeatableProcessing is rw = False;
    has $.jf_fontHeight is rw = 0;

    submethod TWEAK() { $jci_GameCommandCanvas or org::allbinary::game::displayable::canvas::GameCommandCanvas.jclinit; }

    method jclinit() {
        return if $jci_GameCommandCanvas;
        $jci_GameCommandCanvas = True;
        org::allbinary::graphics::displayable::MyCanvas.jclinit;
    }
    method jsget_id() is rw { $jci_GameCommandCanvas or org::allbinary::game::displayable::canvas::GameCommandCanvas.jclinit; $jsf_GameCommandCanvas__id }

    method initFields_GameCommandCanvas() {
        $!jf_repaintProcessor = JR.c('org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory').getInstance_0().create_1(self);
        $!jf_gameInputStrings = JR.c('org::allbinary::game::input::GameInputStrings').getInstance_0();
        $!jf_inputToGameKeyMapping = JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0();
        $!jf_gameKeyFactory = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0();
        $!jf_gameKeyEventFactory = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0();
        $!jf_downGameKeyEventHandler = JR.c('org::allbinary::game::input::event::DownGameKeyEventHandler').getInstance_0();
        $!jf_upGameKeyEventHandler = JR.c('org::allbinary::game::input::event::UpGameKeyEventHandler').getInstance_0();
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_menuInputProcessor = JR.c('org::allbinary::game::displayable::canvas::NoMenuInputProcessor').getInstance_0();
        $!jf_menuPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_menuForm = JR.c('org::allbinary::graphics::form::PaintableForm').getNullPaintableForm_0();
        $!jf_isSingleKeyRepeatableProcessing = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_SINGLE_KEY_REPEAT_PRESS);
        $!jf_fontHeight = 0;
        self;
    }
    method jinit_GameCommandCanvas_4($cmdListener is copy, $name is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_MyCanvas_2($name, JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf_EMPTY_CHILD_NAME_LIST);
        self.initFields_GameCommandCanvas();
        $!jf_repaintBehavior = JR.c('org::allbinary::game::displayable::RepaintBehavior').getInstance_0();
        $!jf_foregroundBasicColor = $foregroundBasicColor;
        $!jf_backgroundBasicColor = $backgroundBasicColor;
        $!jf_foregroundColor = $!jf_foregroundBasicColor.intValue_0();
        $!jf_backgroundColor = $!jf_backgroundBasicColor.intValue_0();
        self.initCommands_1($cmdListener);
        if ((!JR.same($cmdListener, JR.c('javax::microedition::lcdui::NullCommandListener').jsget_NULL_COMMAND_LISTENER))) {
            {
                self.initMenu_0();
                $!jf_repaintProcessor.process_0();
                CATCH { default {
                    my $jcaughtN86711 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN86711, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN86711;
                JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                    } else {
                        JR.throw($jcaughtN86711);
                    }
                } }
            }
        }
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        {
            my $font = $graphics.getFont_0();
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonStrings.jf_START).append_1(self.jf_canvasStrings.jf_FD_WIDTH).appendint_1(JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultCharWidth_1($font)).append_1(self.jf_canvasStrings.jf_FD_HEIGHT).appendint_1($font.getHeight_0()).toString_0(), self, self.jf_canvasStrings.jf_UPDATE_MEASUREMENT);
            $!jf_fontHeight = $font.getHeight_0();
            my $rectangle = self.createRectangle_1($!jf_menuForm.size_0());
            $!jf_menuForm.init_2($rectangle, JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0().jf_VERTICAL_CENTER_FORM);
            self.update_0();
            CATCH { default {
                my $jcaughtN86931 = JR.caught($_);
                if (JR.instanceOf($jcaughtN86931, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN86931;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_canvasStrings.jf_ON_DISPLAY_CHANGE_EVENT, $e);
                } else {
                    JR.throw($jcaughtN86931);
                }
            } }
        }
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onDisplayChangeEvent_1($displayChangeEvent is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonStrings.jf_START).append_1(JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().toString_0()).toString_0(), self, self.jf_canvasStrings.jf_ON_DISPLAY_CHANGE_EVENT);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
    }
    method initCommands_1($cmdListener is copy) {
        self.removeAllCommands_0();
        self.addCommand_1(JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_CLOSE_AND_SHOW_GAME_CANVAS);
        self.setCommandListener_1($cmdListener);
    }
    method initMenu_0() {
        my $form = self.createForm_0();
        $!jf_menuForm = $form;
        if ((!JR.same($form, JR.c('org::allbinary::graphics::form::ScrollSelectionFormNoneFactory').getInstance_0()))) {
            self.setMenuInputProcessor_1(JR.c('org::allbinary::game::displayable::canvas::ImmediateCommandFormInputProcessor').new.jinit_ImmediateCommandFormInputProcessor_4(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), JR.i32(-1), self, $form));
            $!jf_menuPaintable = JR.c('org::allbinary::graphics::form::FormPaintable').new.jinit_FormPaintable_1($form);
        }
        $!jf_repaintBehavior.onChangeRepaint_1(self);
    }
    method createForm_0() {
        my $items = JR.c('org::allbinary::graphics::form::item::CommandTextItemArrayFactory').new.jinit_CommandTextItemArrayFactory_1(JR.c('org::allbinary::graphics::form::item::validation::AllCommandsVisitor').new.jinit_AllCommandsVisitor_0()).getInstance_3(self.getCommandStack_0(), $!jf_backgroundBasicColor, $!jf_foregroundBasicColor);
        my $rectangle = self.createRectangle_1($items.elems);
        return JR.c('org::allbinary::graphics::form::CommandCurrentSelectionFormFactory').getInstance_8(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $items, $rectangle, JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0().jf_VERTICAL_CENTER_FORM, 15, False, $!jf_backgroundBasicColor, $!jf_foregroundBasicColor);
    }
    method createRectangle_1($size is copy) {
        my $height = JR.i32($size * $!jf_fontHeight);
        my $startY = JR.i32((JR.idiv(JR.i32(self.jf_displayInfo.getLastHeight_0() * 2), 3)) - $height);
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        my $rectangle = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3($pointFactory.createXY_2(30, $startY), JR.i32(self.jf_displayInfo.getLastWidth_0() - 30), $startY);
        return $rectangle;
    }
    method open_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'open');
        JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').getInstance_0().addListenerInterface_1(self.getMenuInputProcessor_0());
        JR.c('org::allbinary::game::input::event::GameKeyEventHandler').getInstance_0().addListener_1(self.getMenuInputProcessor_0());
        JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler').getInstance_0().addListenerInterface_1(self);
    }
    method close_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CLOSE);
        JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').getInstance_0().removeListener_1(self.getMenuInputProcessor_0());
        JR.c('org::allbinary::game::input::event::GameKeyEventHandler').getInstance_0().removeListener_1(self.getMenuInputProcessor_0());
        JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler').getInstance_0().removeListener_1(self);
    }
    method update_0() {
        $!jf_repaintProcessor.process_0();
    }
    method getSourceId_0() {
        return $jsf_GameCommandCanvas__id;
    }
    method keyPressed_1($keyCode is copy) {
        self.keyPressedByDevice_2($keyCode, 0);
    }
    method keyReleased_1($keyCode is copy) {
        self.keyReleasedByDevice_2($keyCode, 0);
    }
    method keyRepeated_1($keyCode is copy) {
        self.keyRepeatedByDevice_2($keyCode, 0);
    }
    method keyPressedByDevice_2($keyCode is copy, $deviceId is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).appendint_1($keyCode).toString_0(), self, $!jf_gameInputStrings.jf_KEY_PRESSED);
        self.addGameKeyEvent_3($keyCode, 0, False);
    }
    method keyReleasedByDevice_2($keyCode is copy, $deviceId is copy) {
        self.removeGameKeyEvent_3($keyCode, $deviceId, False);
    }
    method keyRepeatedByDevice_2($keyCode is copy, $deviceId is copy) {
        if ($!jf_isSingleKeyRepeatableProcessing) {
            self.addGameKeyEvent_3($keyCode, $deviceId, True);
        }
    }
    method addGameKeyEvent_3($keyCode is copy, $deviceId is copy, $repeated is copy) {
        {
            my $gameKey = $!jf_inputToGameKeyMapping.getInstanceForCanvas_2(self, $keyCode);
            if ((!JR.same($gameKey, $!jf_gameKeyFactory.jf_NONE))) {
                my $gameKeyEvent = $!jf_gameKeyEventFactory.getInstanceForInput_2(self, $gameKey);
                $!jf_downGameKeyEventHandler.fireEvent_1($gameKeyEvent);
                $!jf_downGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent);
            } else {
                self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_gameInputStrings.jf_NO_KEY).appendint_1($keyCode).toString_0(), self, $!jf_gameInputStrings.jf_ADD_KEY_EVENT);
            }
            CATCH { default {
                my $jcaughtN90398 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90398, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90398;
            self.jf_logUtil.put_4('Key Event Error', self, $!jf_gameInputStrings.jf_ADD_KEY_EVENT, $e);
                } else {
                    JR.throw($jcaughtN90398);
                }
            } }
        }
    }
    method removeGameKeyEvent_3($keyCode is copy, $deviceId is copy, $repeated is copy) {
        {
            my $gameKey = $!jf_inputToGameKeyMapping.getInstanceForCanvas_2(self, $keyCode);
            if ((!JR.same($gameKey, $!jf_gameKeyFactory.jf_NONE))) {
                my $gameKeyEvent = $!jf_gameKeyEventFactory.getInstanceForInput_2(self, $gameKey);
                $!jf_upGameKeyEventHandler.fireEvent_1($gameKeyEvent);
                $!jf_upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent);
            } else {
                self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_gameInputStrings.jf_NO_KEY).appendint_1($keyCode).toString_0(), self, $!jf_gameInputStrings.jf_REMOVE_KEY_EVENT);
            }
            CATCH { default {
                my $jcaughtN90988 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90988, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90988;
            self.jf_logUtil.put_4('Key Event Error', self, $!jf_gameInputStrings.jf_REMOVE_KEY_EVENT, $e);
                } else {
                    JR.throw($jcaughtN90988);
                }
            } }
        }
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $!jf_menuPaintable.paint_1($graphics);
        $!jf_repaintBehavior.repaint_1(self);
    }
    method setMenuInputProcessor_1($menuInputProcessor is copy) {
        $!jf_menuInputProcessor = $menuInputProcessor;
    }
    method getMenuInputProcessor_0() {
        return $!jf_menuInputProcessor;
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameCommandCanvas', org::allbinary::game::displayable::canvas::GameCommandCanvas);


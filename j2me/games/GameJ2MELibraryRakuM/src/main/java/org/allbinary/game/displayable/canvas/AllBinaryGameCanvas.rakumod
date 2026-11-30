# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::RunnableCanvas;
need org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface;
need org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface;
need org::allbinary::game::displayable::canvas::MenuListener;
need org::allbinary::game::IntermissionCompositeInterface;
need org::allbinary::game::IntermissionEnableListenerInterface;
need org::allbinary::game::displayable::canvas::PopupMenuInterface;
need org::allbinary::graphics::displayable::event::DisplayChangeEventListener;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_AllBinaryGameCanvas;
my $jsf_AllBinaryGameCanvas__id = 0;
my $jsf_AllBinaryGameCanvas__TYPE = 2;

class org::allbinary::game::displayable::canvas::AllBinaryGameCanvas is org::allbinary::canvas::RunnableCanvas does org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface does org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface does org::allbinary::game::displayable::canvas::MenuListener does org::allbinary::game::IntermissionCompositeInterface does org::allbinary::game::IntermissionEnableListenerInterface does org::allbinary::game::displayable::canvas::PopupMenuInterface does org::allbinary::graphics::displayable::event::DisplayChangeEventListener does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_basicColorFactory is rw = Any;
    has $.jf_basicSetColorUtil is rw = Any;
    has $.jf_touchFeatureFactory is rw = Any;
    has $.jf_openGLFeatureFactory is rw = Any;
    has $.jf_touchButtonFactory is rw = Any;
    has $.jf_gameAdStateFactory is rw = Any;
    has $.jf_gameStrings is rw = Any;
    has $.jf_gameInputStrings is rw = Any;
    has $.jf_gameStateFactory is rw = Any;
    has $.jf_gameTickTimeDelayHelper is rw = Any;
    has $.jf_gameTickDisplayInfoSingleton is rw = Any;
    has $.jf_gameRunnable is rw = Any;
    has $.jf_gamePauseRunnable is rw = Any;
    has $.jf_formUtil is rw = Any;
    has $.jf_myFormUtil is rw = Any;
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_gameSpecificPaintable is rw = Any;
    has $.jf_sensorGameUpdateProcessor is rw = Any;
    has $.jf_endGameInfo is rw = Any;
    has $.jf_startIntermissionInterface is rw = Any;
    has $.jf_endLevelIntermissionInterface is rw = Any;
    has $.jf_gameLayerManager is rw = Any;
    has $.jf_gameState is rw = Any;
    has $.jf_gameOver is rw = False;
    has $.jf_initialized is rw = False;
    has $.jf_gameStateTimeHelper is rw = Any;
    has $.jf_highScoresHelper is rw = Any;
    has $.jf_highScoreSubmitted is rw = False;
    has $.jf_realHighScoresPaintable is rw = Any;
    has $.jf_highScoresPaintable is rw = Any;
    has $.jf_localPlayerGameInputList is rw = Any;
    has $.jf_isCheating is rw = False;
    has $.jf_hashtable is rw = Any;
    has $.jf_isSingleKeyRepeatableProcessing is rw = False;
    has $.jf_gameInitializationInterfaceFactoryInterface is rw = Any;
    has $.jf_touchButtonsPaintable is rw = Any;
    has $.jf_touchPaintable is rw = Any;
    has $.jf_cheatProcessor is rw = Any;
    has $.jf_gameInputProcessor is rw = Any;
    has $.jf_endGameProcessor is rw = Any;
    has $.jf_realEndGameProcessor is rw = Any;
    has $.jf_startIntermissionProcessor is rw = Any;
    has $.jf_realStartIntermissionProcessor is rw = Any;
    has $.jf_endGamePaintable is rw = Any;
    has $.jf_endGameStatePaintable is rw = Any;
    has $.jf_nonBotPaintable is rw = Any;
    has $.jf_intermissionPaintable is rw = Any;
    has $.jf_startIntermissionPaintable is rw = Any;
    has $.jf_mainStateProcessor is rw = Any;
    has $.jf_processGameProcessor is rw = Any;
    has $.jf_highScoresFactoryInterface is rw = Any;
    has $.jf_startLevel is rw = 0;
    has $.jf_mainMenuInputProcessor is rw = Any;
    has $.jf_popupMenuInputProcessor is rw = Any;
    has $.jf_menuInputProcessor is rw = Any;
    has $.jf_menuForm is rw = Any;
    has $.jf_formPaintable is rw = Any;
    has $.jf_openMenuPaintable is rw = Any;
    has $.jf_menuPaintable is rw = Any;
    has $.jf_currentTouchInputFactory is rw = Any;
    has $.jf_colorFillPaintable is rw = Any;
    has $.jf_baseGameStatistics is rw = Any;
    has $.jf_primaryPlayerQueue is rw = Any;
    has $.jf_secondaryPlayerQueue is rw = Any;
    has $.jf_BUILD_GAME is rw = Any;
    has $.jf_gameTypeFactory is rw = Any;
    has $.jf_screenCapture is rw = Any;
    has $.jf_basicMotionGesturesHandler is rw = Any;
    has $.jf_gameKeyEventHandler is rw = Any;
    has $.jf_gameBehavior is rw = Any;
    has $.jf_menuBehavior is rw = Any;
    has $.jf_progressPaintable is rw = Any;
    has $.jf_fontHeightP is rw = 0;
    has $.jf_gameCanvasStartListener is rw = Any;
    has $.jf_rawGameInputProcessor is rw = Any;
    has $.jf_rawInputProcessor is rw = Any;
    has $.jf_inputProcessor is rw = Any;
    has $.jf_YIELD_SLEEP is rw = 0;

    submethod TWEAK() { $jci_AllBinaryGameCanvas or org::allbinary::game::displayable::canvas::AllBinaryGameCanvas.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryGameCanvas;
        $jci_AllBinaryGameCanvas = True;
        org::allbinary::canvas::RunnableCanvas.jclinit;
    }
    method jsget_id() is rw { $jci_AllBinaryGameCanvas or org::allbinary::game::displayable::canvas::AllBinaryGameCanvas.jclinit; $jsf_AllBinaryGameCanvas__id }
    method jsget_TYPE() is rw { $jci_AllBinaryGameCanvas or org::allbinary::game::displayable::canvas::AllBinaryGameCanvas.jclinit; $jsf_AllBinaryGameCanvas__TYPE }

    method initFields_AllBinaryGameCanvas() {
        $!jf_basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_basicSetColorUtil = JR.c('org::allbinary::graphics::color::BasicColorSetUtil').getInstance_0();
        $!jf_touchFeatureFactory = JR.c('org::allbinary::game::configuration::feature::TouchFeatureFactory').getInstance_0();
        $!jf_openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
        $!jf_touchButtonFactory = JR.c('org::allbinary::input::motion::button::TouchButtonFactory').getInstance_0();
        $!jf_gameAdStateFactory = JR.c('org::allbinary::business::advertisement::GameAdStateFactory').getInstance_0();
        $!jf_gameStrings = JR.c('org::allbinary::game::GameStrings').getInstance_0();
        $!jf_gameInputStrings = JR.c('org::allbinary::game::input::GameInputStrings').getInstance_0();
        $!jf_gameStateFactory = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0();
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        $!jf_gameTickDisplayInfoSingleton = JR.c('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton').getInstance_0();
        $!jf_gameRunnable = JR.c('org::allbinary::game::displayable::canvas::GameCanvasRunnable').new.jinit_GameCanvasRunnable_1(self);
        $!jf_gamePauseRunnable = JR.c('org::allbinary::game::displayable::canvas::GameCanvasPauseRunnable').new.jinit_GameCanvasPauseRunnable_1(self);
        $!jf_formUtil = JR.c('org::allbinary::game::displayable::canvas::FormUtil').getInstance_0();
        $!jf_myFormUtil = JR.c('org::allbinary::game::displayable::canvas::MyFormUtil').getInstance_0();
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_gameSpecificPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_sensorGameUpdateProcessor = JR.c('org::allbinary::input::gyro::SingleSensorGameUpdateProcessor').new.jinit_SingleSensorGameUpdateProcessor_0();
        $!jf_endGameInfo = JR.c('org::allbinary::game::displayable::canvas::EndGameInfo').new.jinit_EndGameInfo_0();
        $!jf_startIntermissionInterface = JR.c('org::allbinary::game::Intermission').new.jinit_Intermission_0();
        $!jf_endLevelIntermissionInterface = JR.c('org::allbinary::game::Intermission').new.jinit_Intermission_0();
        $!jf_gameLayerManager = JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').getNullInstance_0();
        $!jf_gameState = $!jf_gameStateFactory.jf_NO_GAME_STATE;
        $!jf_gameStateTimeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        $!jf_realHighScoresPaintable = JR.c('org::allbinary::game::score::HighScoresPaintable').new.jinit_HighScoresPaintable_0();
        $!jf_highScoresPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_localPlayerGameInputList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_hashtable = self.jf_stdUtil.jf_NULL_TABLE;
        $!jf_gameInitializationInterfaceFactoryInterface = JR.c('org::allbinary::game::init::BasicBuildGameInitializerFactory').jsget_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY;
        $!jf_touchButtonsPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_touchPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_cheatProcessor = JR.c('org::allbinary::game::input::NoPlayerGameInput').getInstance_0();
        $!jf_gameInputProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_endGameProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_realEndGameProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_startIntermissionProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_realStartIntermissionProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_endGamePaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_endGameStatePaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_nonBotPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_intermissionPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_startIntermissionPaintable = JR.c('org::allbinary::graphics::paint::NullInitUpdatePaintable').getInstance_0();
        $!jf_mainStateProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_processGameProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_mainMenuInputProcessor = JR.c('org::allbinary::game::displayable::canvas::NoMenuInputProcessor').getInstance_0();
        $!jf_popupMenuInputProcessor = JR.c('org::allbinary::game::displayable::canvas::NoMenuInputProcessor').getInstance_0();
        $!jf_menuInputProcessor = JR.c('org::allbinary::game::displayable::canvas::NoMenuInputProcessor').getInstance_0();
        $!jf_menuForm = JR.c('org::allbinary::graphics::form::ScrollSelectionForm').getNullScrollSelectionForm_0();
        $!jf_formPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_openMenuPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_menuPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_currentTouchInputFactory = JR.c('org::allbinary::input::motion::button::NoButtonsTouchInputFactory').getInstance_0();
        $!jf_colorFillPaintable = JR.c('org::allbinary::game::paint::ColorFillPaintableFactory').getInstance_0().getInstance_2($!jf_basicColorFactory.jf_BLACK, True);
        $!jf_baseGameStatistics = JR.c('org::allbinary::canvas::GameStatisticsFactory').getInstance_0();
        $!jf_primaryPlayerQueue = JR.c('org::allbinary::media::audio::PrimaryPlayerQueueFactory').getInstance_0();
        $!jf_secondaryPlayerQueue = JR.c('org::allbinary::media::audio::SecondaryPlayerQueueFactory').getInstance_0();
        $!jf_BUILD_GAME = 'buildGame';
        $!jf_gameTypeFactory = JR.c('org::allbinary::game::GameTypeFactory').getInstance_0();
        $!jf_screenCapture = JR.c('org::allbinary::graphics::ScreenCaptureFactory').getInstance_0();
        $!jf_basicMotionGesturesHandler = JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').getInstance_0();
        $!jf_gameKeyEventHandler = JR.c('org::allbinary::game::input::event::GameKeyEventHandler').getInstance_0();
        $!jf_progressPaintable = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getLazyInstance_0();
        $!jf_gameCanvasStartListener = JR.c('org::allbinary::game::displayable::canvas::NullDemoPaintable').jsget_NULL_DEMO_PAINTABLE;
        $!jf_rawGameInputProcessor = JR.c('org::allbinary::game::displayable::canvas::GameCanvasInputProcessor').new.jinit_GameCanvasInputProcessor_1(self);
        $!jf_rawInputProcessor = JR.c('org::allbinary::game::displayable::canvas::FormInputProcessor').new.jinit_FormInputProcessor_1(self);
        $!jf_inputProcessor = self.getRawGameInputProcessor_0();
        $!jf_YIELD_SLEEP = 100;
        self;
    }
    method jinit_AllBinaryGameCanvas_5($commandListener is copy, $gameLayerManager is copy, $highScoresFactoryInterface is copy, $gameInitializationInterfaceFactoryInterface is copy, $buffered is copy) {
        self.jinit_RunnableCanvas_3($commandListener, JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf_EMPTY_CHILD_NAME_LIST, True);
        self.initFields_AllBinaryGameCanvas();
        $!jf_highScoresHelper = $highScoresFactoryInterface.createHighScoresHelper_0();
        $!jf_gameInitializationInterfaceFactoryInterface = $gameInitializationInterfaceFactoryInterface;
        self.init_2($gameLayerManager, $buffered);
        $!jf_highScoresFactoryInterface = $highScoresFactoryInterface;
        if (((JR.same($!jf_gameLayerManager.getGameInfo_0().getGameType_0(), $!jf_gameTypeFactory.jf_BOT)) || (JR.same($!jf_gameLayerManager.getGameInfo_0().getGameType_0(), $!jf_gameTypeFactory.jf_NONE)))) {
            $!jf_gameBehavior = JR.c('org::allbinary::game::displayable::canvas::DemoGameBehavior').getInstance_0();
            $!jf_menuBehavior = JR.c('org::allbinary::game::displayable::canvas::BaseMenuBehavior').getInstance_0();
        } else {
            $!jf_gameBehavior = JR.c('org::allbinary::game::displayable::canvas::BaseGameBehavior').getInstance_0();
            $!jf_menuBehavior = self.getInGameMenuBehavior_0();
        }
        self.initPopupMenu_0();
        self.initMenu_0();
        self.initSpecialPaint_0();
        JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler').getInstance_0().addListenerInterface_1(self);
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        {
            my $font = $graphics.getFont_0();
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonStrings.jf_START).append_1(self.jf_canvasStrings.jf_FD_WIDTH).appendint_1(JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultCharWidth_1($font)).append_1(self.jf_canvasStrings.jf_FD_HEIGHT).appendint_1($font.getHeight_0()).toString_0(), self, self.jf_canvasStrings.jf_UPDATE_MEASUREMENT);
            $!jf_fontHeightP = $font.getHeight_0();
            $!jf_myFormUtil.updateMeasurement_1($graphics);
            my $popupMenuRectangle = $!jf_myFormUtil.getPopupMenuRectangle_0();
            my $basicPopupMenuPaintable = (self.getOpenMenuPaintable_0());
            $basicPopupMenuPaintable.init_1($popupMenuRectangle);
            if ((!JR.same(self.getPopupMenuInputProcessor_0(), JR.c('org::allbinary::game::displayable::canvas::NoMenuInputProcessor').getInstance_0()))) {
                my $popupMenuInputProcessor = (self.getPopupMenuInputProcessor_0());
                $popupMenuInputProcessor.init_1($popupMenuRectangle);
            }
            $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
            CATCH { default {
                my $jcaughtN107799 = JR.caught($_);
                if (JR.instanceOf($jcaughtN107799, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN107799;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_canvasStrings.jf_ON_DISPLAY_CHANGE_EVENT, $e);
                } else {
                    JR.throw($jcaughtN107799);
                }
            } }
        }
    }
    method getInGameMenuBehavior_0() {
        return JR.c('org::allbinary::game::displayable::canvas::InGameMenuBehavior').getInstance_0();
    }
    method setCurrentThread_0() {
        if (JR.c('org::allbinary::J2MEUtil').isHTML_0()) {
            self.org::allbinary::canvas::RunnableCanvas::setCurrentThreadFake_0();
        } else {
            self.org::allbinary::canvas::RunnableCanvas::setCurrentThread_0();
        }
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onDisplayChangeEvent_1($displayChangeEvent is copy) {
        {
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonStrings.jf_START).append_1(JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().toString_0()).toString_0(), self, self.jf_canvasStrings.jf_UPDATE_MEASUREMENT);
            $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
            $!jf_menuBehavior.onDisplayChangeEvent_2(self, $displayChangeEvent);
            CATCH { default {
                my $jcaughtN108905 = JR.caught($_);
                if (JR.instanceOf($jcaughtN108905, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN108905;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_canvasStrings.jf_ON_DISPLAY_CHANGE_EVENT, $e);
                } else {
                    JR.throw($jcaughtN108905);
                }
            } }
        }
    }
    method updateMenuFromEvent_1($displayChangeEvent is copy) {
        my $formType = JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0().getFormType_0();
        my $rectangle = $!jf_formUtil.createFormRectangle_0();
        $!jf_menuForm.init_2($rectangle, $formType);
        if ((!JR.same($!jf_currentTouchInputFactory, JR.c('org::allbinary::input::motion::button::NoButtonsTouchInputFactory').getInstance_0()))) {
            $!jf_touchButtonFactory.toggle_2(self.isPaused_0(), $!jf_currentTouchInputFactory.getList_0());
        }
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
    }
    method processSleep_0() {
        self.org::allbinary::canvas::RunnableCanvas::processSleep_0();
        if (JR.c('org::allbinary::media::audio::AllBinaryMediaManager').update_0()) {
            if ((!$!jf_primaryPlayerQueue.process_0())) {
                $!jf_secondaryPlayerQueue.process_0();
            }
        }
        if (($!jf_menuInputProcessor.processInputList_0() != JR.i32(-1))) {
            self.jf_runnableCanvasRefreshHelper.process_0();
        }
    }
    method initPopupMenu_0() {
        if ((JR.same($!jf_popupMenuInputProcessor, JR.c('org::allbinary::game::displayable::canvas::NoMenuInputProcessor').getInstance_0()))) {
            my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
            my $popupMenuRectangle = $!jf_myFormUtil.getPopupMenuRectangle_0();
            if ($features.isFeature_1($!jf_touchFeatureFactory.jf_TOUCH_ENABLED)) {
                self.setOpenMenuPaintable_1(JR.c('org::allbinary::game::displayable::canvas::BasicPopupMenuPaintable').new.jinit_BasicPopupMenuPaintable_3($popupMenuRectangle, $!jf_gameLayerManager.getBackgroundBasicColor_0(), $!jf_gameLayerManager.getForegroundBasicColor_0()));
                self.setPopupMenuInputProcessor_1(JR.c('org::allbinary::game::displayable::canvas::PopupMenuInputProcessor').new.jinit_PopupMenuInputProcessor_4(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), JR.i32(-1), self, $popupMenuRectangle));
            }
        } else {
        }
    }
    method initMenu_0() {
        {
            $!jf_menuBehavior.initMenu_1(self);
            CATCH { default {
                my $jcaughtN110260 = JR.caught($_);
                if (JR.instanceOf($jcaughtN110260, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN110260;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'initMenu', $e);
                } else {
                    JR.throw($jcaughtN110260);
                }
            } }
        }
    }
    method initMenu2_0() {
        self.closeMenu_0();
        my $formType = JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0().getFormType_0();
        my $gameLimitedCommandTextItemArrayFactory = JR.c('org::allbinary::game::displayable::canvas::GameLimitedCommandTextItemArrayFactory').getInstance_0();
        my $commandTextItemArrayFactory = $gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory_0();
        my $items = $commandTextItemArrayFactory.getInstance_3(self.getCommandStack_0(), $!jf_gameLayerManager.getBackgroundBasicColor_0(), $!jf_gameLayerManager.getForegroundBasicColor_0());
        my $rectangle = $!jf_formUtil.createFormRectangle_0();
        self.setMenuForm_1(JR.c('org::allbinary::graphics::form::CommandCurrentSelectionFormFactory').getInstance_8(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $items, $rectangle, $formType, 25, False, $!jf_gameLayerManager.getBackgroundBasicColor_0(), $!jf_gameLayerManager.getForegroundBasicColor_0()));
        my $scrollSelectionForm = self.getMenuForm_0();
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if ($features.isFeature_1($!jf_touchFeatureFactory.jf_TOUCH_ENABLED)) {
            $!jf_mainMenuInputProcessor = JR.c('org::allbinary::game::displayable::canvas::PopupCommandFormInputProcessor').new.jinit_PopupCommandFormInputProcessor_5(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), JR.i32(-1), self, $scrollSelectionForm, self.getPopupMenuInputProcessor_0());
        } else {
        }
        self.setMenuInputProcessor_1(self.getPopupMenuInputProcessor_0());
        if ((!JR.same($scrollSelectionForm, JR.c('org::allbinary::graphics::form::ScrollSelectionFormNoneFactory').getInstance_0()))) {
            self.setFormPaintable_1(JR.c('org::allbinary::graphics::form::FormPaintable').new.jinit_FormPaintable_1($scrollSelectionForm));
        } else {
        }
        self.closeMenu_0();
    }
    method updateMenu_0() {
        {
            $!jf_menuBehavior.updateMenu_1(self);
            CATCH { default {
                my $jcaughtN111301 = JR.caught($_);
                if (JR.instanceOf($jcaughtN111301, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN111301;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'initMenu', $e);
                } else {
                    JR.throw($jcaughtN111301);
                }
            } }
        }
    }
    method updateMenu2_0() {
        my $scrollSelectionForm = self.getMenuForm_0();
        $scrollSelectionForm.deleteAll_0();
        my $gameLimitedCommandTextItemArrayFactory = JR.c('org::allbinary::game::displayable::canvas::GameLimitedCommandTextItemArrayFactory').getInstance_0();
        my $commandTextItemArrayFactory = $gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory_0();
        my $items = $commandTextItemArrayFactory.getInstance_3(self.getCommandStack_0(), $!jf_gameLayerManager.getBackgroundBasicColor_0(), $!jf_gameLayerManager.getForegroundBasicColor_0());
        my $size = $items.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $scrollSelectionForm.append_1($items[$index]);
        }
        }
        my $formType = JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0().getFormType_0();
        my $rectangle = $!jf_formUtil.createFormRectangle_0();
        $scrollSelectionForm.init_2($rectangle, $formType);
    }
    method pause_0() {
        $!jf_gameBehavior.pause_1(self);
        self.closeMenu_0();
        self.org::allbinary::canvas::RunnableCanvas::pause_0();
        $!jf_touchButtonFactory.toggle_2(self.isPaused_0(), JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0());
        self.jf_tsUtil.gc_0();
    }
    method unPause_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, $!jf_gameStrings.jf_UNPAUSE);
        self.closeMenu_0();
        self.jf_tsUtil.gc_0();
        self.org::allbinary::canvas::RunnableCanvas::unPause_0();
        $!jf_touchButtonFactory.toggle_2(self.isPaused_0(), JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0());
        $!jf_gameBehavior.unPause_1(self);
    }
    method isPausable_0() {
        if ((JR.same(JR.c('org::allbinary::graphics::opengles::CurrentDisplayableFactory').getInstance_0().getUsedRunnable_0(), JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').getInstance_0()))) {
            return True;
        } else {
            return False;
        }
    }
    method popupMenu_0() {
        $!jf_menuBehavior.popupMenu_1(self);
    }
    method popupMenu2_0() {
        $!jf_primaryPlayerQueue.add_1(JR.c('org::allbinary::media::audio::SelectSound').getInstance_0());
        self.setMenuPaintable_1(self.getFormPaintable_0());
        self.setMenuInputProcessor_1($!jf_mainMenuInputProcessor);
        $!jf_basicMotionGesturesHandler.addListenerInterface_1($!jf_mainMenuInputProcessor);
        $!jf_gameKeyEventHandler.addListener_1($!jf_mainMenuInputProcessor);
    }
    method toggleMenu_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, $!jf_gameStrings.jf_TOGGLE_MENU);
        if ((JR.same(self.getMenuPaintable_0(), self.getOpenMenuPaintable_0()))) {
            self.pause_0();
            self.updateMenu_0();
            self.popupMenu_0();
        } elsif ((JR.same(self.getMenuPaintable_0(), self.getFormPaintable_0()))) {
            $!jf_primaryPlayerQueue.add_1(JR.c('org::allbinary::media::audio::SelectSound').getInstance_0());
            self.unPause_0();
        }
    }
    method closeMenu_0() {
        $!jf_menuBehavior.closeMenu_1(self);
    }
    method closeMenu2_0() {
        self.setMenuPaintable_1(self.getOpenMenuPaintable_0());
        $!jf_basicMotionGesturesHandler.removeListener_1($!jf_mainMenuInputProcessor);
        $!jf_gameKeyEventHandler.removeListener_1($!jf_mainMenuInputProcessor);
        self.setMenuInputProcessor_1(self.getPopupMenuInputProcessor_0());
    }
    method open_0() {
        $!jf_basicMotionGesturesHandler.addListenerInterface_1($!jf_menuInputProcessor);
        $!jf_gameKeyEventHandler.addListener_1($!jf_menuInputProcessor);
    }
    method close_0() {
        $!jf_basicMotionGesturesHandler.removeListener_1($!jf_menuInputProcessor);
        $!jf_gameKeyEventHandler.removeListener_1($!jf_menuInputProcessor);
        $!jf_primaryPlayerQueue.clear_0();
        $!jf_secondaryPlayerQueue.clear_0();
    }
    method processorInit_0() {
        self.setMainStateProcessor_1(JR.c('org::allbinary::canvas::Processor').getInstance_0());
        self.setProcessGameProcessorInit_0();
    }
    method setProcessGameProcessorInit_0() {
        self.setProcessGameProcessor_1(JR.c('org::allbinary::game::displayable::canvas::GameProcessor').new.jinit_GameProcessor_1(self));
    }
    method initSpecialPaint_0() {
        $!jf_menuBehavior.initSpecialPaint_1(self);
    }
    method init_2($gameLayerManager is copy, $buffered is copy) {
        $!jf_gameStateTimeHelper.setStartTimeTNT_0();
        self.setHighScoreSubmitted_1(False);
        self.setLayerManager_1($gameLayerManager);
        if ((!$buffered)) {
            my $BUFF_MESSAGE = 'XXX Not Buffering Causes Concurrency Issues XXX';
            self.jf_logUtil.putF_3($BUFF_MESSAGE, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Buffering is disabled'));
        }
        self.setGameInputProcessor_1(JR.c('org::allbinary::canvas::Processor').getInstance_0());
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if ($features.isFeature_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0().jf_CHEATING)) {
            $!jf_isCheating = True;
            $!jf_cheatProcessor = JR.c('org::allbinary::game::displayable::canvas::CheatGameInputProcessor').new.jinit_CheatGameInputProcessor_1(self);
            $!jf_gameKeyEventHandler.addListener_1($!jf_cheatProcessor);
        } else {
            $!jf_isCheating = False;
            $!jf_cheatProcessor = JR.c('org::allbinary::game::input::NoPlayerGameInput').getInstance_0();
        }
        $!jf_realEndGameProcessor = JR.c('org::allbinary::game::displayable::canvas::EndGameProcessor').new.jinit_EndGameProcessor_1(self);
        self.setEndGameProcessor_1(JR.c('org::allbinary::canvas::Processor').getInstance_0());
        $!jf_realStartIntermissionProcessor = JR.c('org::allbinary::game::displayable::canvas::StartIntermissionProcessor').new.jinit_StartIntermissionProcessor_1(self);
        $!jf_startIntermissionProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        self.setEndGameStatePaintable_1(JR.c('org::allbinary::game::displayable::canvas::EndGamePaintable').new.jinit_EndGamePaintable_1(self));
        self.setEndGamePaintable_1(JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0());
        self.setIntermissionPaintable_1(JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0());
        self.getStartIntermissionInterface_0().setListener_1(self);
    }
    method notifyIntermission_1($enable is copy) {
        if ($enable) {
            $!jf_startIntermissionProcessor = $!jf_realStartIntermissionProcessor;
        } else {
            $!jf_startIntermissionProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        }
        if ($enable) {
            self.setIntermissionPaintable_1(self.getStartIntermissionPaintable_0());
        } else {
            self.setIntermissionPaintable_1(JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0());
        }
    }
    method mediaInit_0() {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(self.jf_commonStrings.jf_NOT_IMPLEMENTED, self);
    }
    method initConfigurable_1($abeClientInformation is copy) {
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        $progressCanvas.addNormalPortion_2(50, 'Setting Configurables');
        JR.c('org::allbinary::game::init::GameInitializationUtil').getInstance_0().initGame_3($abeClientInformation, self, $!jf_gameInitializationInterfaceFactoryInterface);
        my $gameFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0();
        my $changedGameFeatureListener = JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0();
        if ($changedGameFeatureListener.isChangedFeature_1($gameFeatureFactory.jf_SOUND)) {
            my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Sound Changing To: ').appendboolean_1($features.isFeature_1($gameFeatureFactory.jf_SOUND)).toString_0(), self, 'initConfigurable');
            self.mediaInit_0();
            $changedGameFeatureListener.remove_1($gameFeatureFactory.jf_SOUND);
        }
        my $sensorFeatureFactory = JR.c('org::allbinary::game::configuration::feature::SensorFeatureFactory').getInstance_0();
        if ((($changedGameFeatureListener.isChangedFeature_1($sensorFeatureFactory.jf_ORIENTATION_SENSORS) || $changedGameFeatureListener.isChangedFeature_1($sensorFeatureFactory.jf_NO_ORIENTATION)) || $changedGameFeatureListener.isChangedFeature_1($sensorFeatureFactory.jf_SIMULATED_ORIENTATION_SENSORS))) {
            $changedGameFeatureListener.remove_1($sensorFeatureFactory.jf_NO_ORIENTATION);
            $changedGameFeatureListener.remove_1($sensorFeatureFactory.jf_ORIENTATION_SENSORS);
            $changedGameFeatureListener.remove_1($sensorFeatureFactory.jf_SIMULATED_ORIENTATION_SENSORS);
        }
        my $resourceLoadingLevelFactory = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0();
        self.loadResourceLoadingLevel_1($resourceLoadingLevelFactory.jf_LOAD_GAME);
    }
    method initApp_1($abeClientInformation is copy) {
        self.initConfigurable_1($abeClientInformation);
        self.processorInit_0();
        $!jf_sensorGameUpdateProcessor.process_1($!jf_gameLayerManager);
        $!jf_sensorGameUpdateProcessor.sendNotifications_1($!jf_gameLayerManager);
        self.initTouch_0();
    }
    method initTouch_0() {
        my $gameInitializedEvent = JR.c('org::allbinary::game::init::GameInitializationUtil').getInstance_0().jf_EVENT;
        my $resourceLoadingLevelFactory = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0();
        $gameInitializedEvent.setResourceLoadingLevel_1($resourceLoadingLevelFactory.jf_LOAD_TOUCH);
        JR.c('org::allbinary::game::configuration::event::GameInitializedEventHandler').getInstance_0().fireEvent_1($gameInitializedEvent);
        $!jf_touchButtonFactory.defaultList_0();
        self.updateTouch_0();
        self.postInitTouch_0();
    }
    method updateCurrentTouchInputFactory_1($nextTouchInput is copy) {
        if ((!JR.same($nextTouchInput, $!jf_currentTouchInputFactory))) {
            $!jf_currentTouchInputFactory = $nextTouchInput;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($!jf_currentTouchInputFactory.toString_0(), self, $!jf_gameInputStrings.jf_UDPATE_CURRENT_TOUCH_INPUT_FACTORY);
            $!jf_touchButtonFactory.toggle_2(self.isPaused_0(), $!jf_currentTouchInputFactory.getList_0());
        }
    }
    method updateTouch_0() {
        $!jf_gameBehavior.updateTouch_1(self);
    }
    method updateTouch2_0() {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if ($features.isFeature_1($!jf_touchFeatureFactory.jf_AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            if ((JR.i32($!jf_gameLayerManager.getGameInfo_0().getCurrentLevel_0() - self.getStartLevel_0()) == 1)) {
                self.setTouchPaintableP_1(JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0());
            }
        }
    }
    method postInitTouch_0() {
        self.setTouchButtonsPaintable_1(JR.c('org::allbinary::input::motion::button::TouchButtonsPaintableFactory').getInstance_1($!jf_gameLayerManager.getForegroundBasicColor_0()));
        self.updateScreenButtonPaintable_0();
    }
    method initCommands_1($cmdListener is copy) {
        self.removeAllCommands_0();
        self.addCommands_0();
        self.setCommandListener_1($cmdListener);
    }
    method addCommands_0() {
        my $gameCommandsFactory = JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0();
        my $myCommandsFactory = JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').getInstance_0();
        if ((!JR.same(JR.c('org::allbinary::debug::DebugFactory').getInstance_0(), JR.c('org::allbinary::debug::NoDebug').getInstance_0()))) {
            self.addCommand_1($gameCommandsFactory.jf_START_TRACE);
        }
        self.addCommand_1($gameCommandsFactory.jf_RESTART_COMMAND);
        self.addCommand_1($myCommandsFactory.jf_PAUSE_COMMAND);
        self.addCommand_1($gameCommandsFactory.jf_QUIT_COMMAND);
        my $isOverScan = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0().isOverScan_0();
        if (JR.c('org::allbinary::J2MEUtil').isHTML_0()) {
        } elsif (JR.c('org::allbinary::game::layer::SWTUtil').jsget_isSWT) {
        } elsif ((!$isOverScan)) {
            if ((JR.c('org::allbinary::input::motion::button::TouchScreenFactory').getInstance_0().isTouch_0() && JR.c('org::allbinary::game::configuration::InGameFeatures').new.jinit_InGameFeatures_0().isAny_0())) {
                self.addCommand_1(JR.c('org::allbinary::game::configuration::InGameOptionsForm').jsget_DISPLAY);
            }
            self.addCommand_1($gameCommandsFactory.jf_SAVE);
            self.addCommand_1($gameCommandsFactory.jf_DISPLAY_LOAD_FORM);
        }
    }
    method itemStateChanged_1($item is copy) {
        {
            my $itemLabel = $item.getLabel_0();
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonLabels.jf_ITEM_LABEL).append_1($itemLabel).toString_0(), self, 'itemStateChanged');
            if (JR.instanceOf($item, JR.c('javax::microedition::lcdui::ChoiceGroup'))) {
                my $gameFeatureUtil = JR.c('org::allbinary::game::configuration::feature::GameFeatureUtil').getInstance_0();
                if ($gameFeatureUtil.isExclusive_1($itemLabel)) {
                    $gameFeatureUtil.updateExclusiveForChoiceGroup_1($item);
                } else {
                    $gameFeatureUtil.updateMultiple_1($item);
                }
            }
            $!jf_sensorGameUpdateProcessor.process_1($!jf_gameLayerManager);
            self.updateTouch_0();
            self.updateScreenButtonPaintable_0();
            $!jf_sensorGameUpdateProcessor.sendNotifications_1($!jf_gameLayerManager);
            CATCH { default {
                my $jcaughtN117914 = JR.caught($_);
                if (JR.instanceOf($jcaughtN117914, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN117914;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'itemStateChanged', $e);
                } else {
                    JR.throw($jcaughtN117914);
                }
            } }
        }
    }
    method updateScreenButtonPaintable_0() {
        $!jf_gameBehavior.updateScreenButtonPaintable_1(self);
    }
    method updateScreenButtonPaintable2_0() {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if ($features.isFeature_1($!jf_touchFeatureFactory.jf_AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
            self.setTouchPaintableP_1(self.getTouchButtonsPaintable_0());
            self.setStartLevel_1($!jf_gameLayerManager.getGameInfo_0().getCurrentLevel_0());
        } elsif ($features.isFeature_1($!jf_touchFeatureFactory.jf_SHOW_SCREEN_BUTTONS)) {
            self.setTouchPaintableP_1(self.getTouchButtonsPaintable_0());
        } elsif ($features.isFeature_1($!jf_touchFeatureFactory.jf_HIDE_SCREEN_BUTTONS)) {
            self.setTouchPaintableP_1(JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0());
        } else {
            self.setTouchPaintableP_1(JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0());
        }
    }
    method getLayerManager_0() {
        return $!jf_gameLayerManager;
    }
    method setLayerManager_1($layerManager is copy) {
        $!jf_gameLayerManager = $layerManager;
    }
    method isGameOver_0() {
        return $!jf_gameOver;
    }
    method setGameOver_1($gameOver is copy) {
        $!jf_gameOver = $gameOver;
    }
    method processGameOver_0() {
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(self.jf_commonStrings.jf_START, self, $!jf_gameStrings.jf_SET_GAME_OVER);
        self.setGameOver_1(True);
        self.removePauseCommand_0();
        self.setGameState_1($!jf_gameStateFactory.jf_SHOW_END_RESULT_GAME_STATE);
        self.setEndGamePaintable_1(self.getEndGameStatePaintable_0());
    }
    method isHighScoreSubmitted_0() {
        return $!jf_highScoreSubmitted;
    }
    method setHighScoreSubmitted_1($highScoreSubmitted is copy) {
        $!jf_highScoreSubmitted = $highScoreSubmitted;
        if ($highScoreSubmitted) {
            $!jf_highScoresHelper.setSelectedHighScores_1(JR.c('org::allbinary::game::score::NullHighScoresSingletonFactory').getInstance_0());
        }
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('isHighScoreSubmitted: ').appendboolean_1($highScoreSubmitted).toString_0(), self, 'setHighScoreSubmitted');
    }
    method getGameState_0() {
        return $!jf_gameState;
    }
    method setGameState_1($gameState is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_gameStrings.jf_GAME_STATE).append_1(self.jf_stringUtil.toString_1($gameState)).toString_0(), self, $!jf_gameStrings.jf_SET_GAME_STATE);
        $!jf_gameState = $gameState;
        $!jf_gameStateTimeHelper.setStartTimeTNT_0();
        self.updateEndGameProcessor_0();
        self.updateGameKeyEventProcessor_0();
        $!jf_gameBehavior.setGameState_1(self);
    }
    method updateGameState_0() {
        my $gameAdState = $!jf_gameAdStateFactory.getCurrentInstance_0();
        $gameAdState.processAdState_2($!jf_gameState, $!jf_gameLayerManager.getGameInfo_0().getGameType_0());
        if ((!JR.same($!jf_gameState, $!jf_gameStateFactory.jf_PLAYING_GAME_STATE))) {
            $gameAdState.processPageAdState_0();
        }
    }
    method updateGameKeyEventProcessor_0() {
        if (((!JR.same(self.getGameState_0(), $!jf_gameStateFactory.jf_PLAYING_GAME_STATE)) || $!jf_isCheating)) {
        } else {
        }
    }
    method removeAllGameKeyInputListenersOnBuild_0() {
        self.removeAllGameKeyInputListeners_0();
    }
    method removeAllGameKeyInputListeners_0() {
        $!jf_gameBehavior.removeAllGameKeyInputListeners_1(self);
    }
    method removeAllGameKeyInputListeners2_0() {
        self.jf_logUtil.putF_3('Remove PlayerInput Listeners', self, 'removeAllGameKeyInputListeners');
        {
            my $index = JR.i32($!jf_localPlayerGameInputList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $playerGameInput = $!jf_localPlayerGameInputList.get_1($index);
            self.removeKeyInputListener_1($playerGameInput);
            $playerGameInput.removeNonAIInputGameKeyEvents_0();
        }
        }
    }
    method removeKeyInputListener_1($playerGameInput is copy) {
        $!jf_gameKeyEventHandler.removeListener_1($playerGameInput);
    }
    method updateEndGameProcessor_0() {
        $!jf_gameBehavior.updateEndGameProcessor_1(self);
    }
    method updateEndGameProcessor2_0() {
        if (((JR.same(self.getGameState_0(), $!jf_gameStateFactory.jf_SHOW_END_RESULT_GAME_STATE)) || (JR.same(self.getGameState_0(), $!jf_gameStateFactory.jf_SHOW_HIGH_SCORE_GAME_STATE)))) {
            self.setEndGameProcessor_1($!jf_realEndGameProcessor);
        } else {
            self.setEndGameProcessor_1(JR.c('org::allbinary::canvas::Processor').getInstance_0());
        }
    }
    method buildGameInit_1($isPortion is copy) {
    }
    method cleanupGame_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CLEANUP);
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        $progressCanvas.addNormalPortion_2(10, 'Cleaning Up');
        $!jf_primaryPlayerQueue.clear_0();
        $!jf_secondaryPlayerQueue.clear_0();
        JR.c('org::allbinary::game::displayable::GameLevelDisplayChangeEventListenersFactory').getInstance_0().clear_0();
    }
    method loadResourceLoadingLevel_1($resourceLoadingLevel is copy) {
        my $gameInitializedEvent = JR.c('org::allbinary::game::init::GameInitializationUtil').getInstance_0().jf_EVENT;
        $gameInitializedEvent.setResourceLoadingLevel_1($resourceLoadingLevel);
        JR.c('org::allbinary::game::configuration::event::GameInitializedEventHandler').getInstance_0().fireEvent_1($gameInitializedEvent);
    }
    method loadResources_1($level is copy) {
        my $gameInitializedEvent = JR.c('org::allbinary::game::init::GameInitializationUtil').getInstance_0().jf_EVENT;
        $gameInitializedEvent.setLevel_1($level);
        JR.c('org::allbinary::game::configuration::event::GameInitializedEventHandler').getInstance_0().fireEvent_1($gameInitializedEvent);
    }
    method updateColor_0() {
    }
    method buildGame_1($portion is copy) {
        $!jf_screenCapture.endRecording_0();
        $!jf_screenCapture.startRecording_0();
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        $progressCanvas.addNormalPortion_2($portion, 'Generic Build');
        self.removeAllGameKeyInputListenersOnBuild_0();
        self.updateTouch_0();
        $progressCanvas.addNormalPortion_2($portion, 'High Scores');
        $!jf_highScoresFactoryInterface.fetchHighScores_2($!jf_gameLayerManager.getGameInfo_0(), $!jf_highScoresHelper);
        self.setHighScoresPaintable_1(JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0());
        $progressCanvas.addNormalPortion_2($portion, 'Finishing.');
        self.getEndGameInfoP_0().update_2(self.getLayerManager_0().getGameInfo_0(), self);
        $!jf_isSingleKeyRepeatableProcessing = $features.isFeature_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_SINGLE_KEY_REPEAT_PRESS);
        self.setGameOver_1(False);
        $progressCanvas.addNormalPortion_2($portion, 'Finishing..');
        self.updateColor_0();
        self.getStartIntermissionPaintable_0().update_0();
        if ((!self.isRunningInAnotherThread_0())) {
            return;
        }
        $progressCanvas.addNormalPortion_2($portion, 'Finishing...');
        if ((self.isMainCanvas_0() || (!self.isInitialized_0()))) {
            if ($features.isFeature_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_LOAD_ONDEMAND)) {
                if (((self.getCustomCommandListener_0()).defined)) {
                    $progressCanvas.end_0();
                }
            } else {
                $progressCanvas.end_0();
            }
            self.setInitialized_1(True);
        }
        if ((JR.same(self.getCustomCommandListener_0(), JR.c('javax::microedition::lcdui::NullCommandListener').jsget_NULL_COMMAND_LISTENER))) {
            self.jf_logUtil.putF_3('Show Game Paintable in DemoCanvas Thread', self, $!jf_BUILD_GAME);
            $!jf_gameCanvasStartListener.showGamePaintable_0();
        } else {
            self.jf_logUtil.putF_3('No GameCanvasStartListener', self, $!jf_BUILD_GAME);
        }
        $!jf_colorFillPaintable.setBasicColorP_1($!jf_gameLayerManager.getBackgroundBasicColor_0());
        $!jf_gameBehavior.buildGame_1(self);
    }
    method buildGame2_0() {
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_gameInputStrings.jf_ENABLE_PLAYER_GAME_INPUTS).appendint_1($!jf_localPlayerGameInputList.size_0()).toString_0(), self, $!jf_BUILD_GAME);
        my $playerGameInput = Any;
        {
            my $index = JR.i32($!jf_localPlayerGameInputList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $playerGameInput = $!jf_localPlayerGameInputList.get_1($index);
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_gameInputStrings.jf_ENABLE_PLAYER_GAME_INPUT).append_1($playerGameInput.toString_0()).toString_0(), self, $!jf_BUILD_GAME);
            $playerGameInput.removeNonAIInputGameKeyEvents_0();
            self.addKeyInputListener_1($playerGameInput);
        }
        }
    }
    method addKeyInputListener_1($playerGameInput is copy) {
        JR.c('org::allbinary::game::input::event::GameKeyEventHandler').getInstance_0().addListenerForPlayer_2($playerGameInput, $playerGameInput.getPlayerInputId_0());
    }
    method setGameCanvasStartListener_1($gameCanvasStartListener is copy) {
        $!jf_gameCanvasStartListener = $gameCanvasStartListener;
    }
    method loadState_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_LOAD);
        my $hashtable = self.getLoadStateHashtable_0();
        if (((($hashtable).defined) && ($hashtable.size_0() > 0))) {
            my $levelAsString = $hashtable.get_1(JR.c('org::allbinary::game::GameInfo').jsget_LEVEL_NAME);
            my $level = JR.c('java::lang::Integer').valueOf_1($levelAsString).intValue_0();
            my $gameInfo = $!jf_gameLayerManager.getGameInfo_0();
            $gameInfo.setCurrentLevel_1($level);
        }
    }
    method getLoadStateHashtable_0() {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonLabels.jf_START_LABEL).append_1(self.jf_stringUtil.toString_1($!jf_hashtable)).toString_0(), self, 'getLoadStateHashtable');
        return $!jf_hashtable;
    }
    method setLoadStateHashtable_1($hashtable is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonLabels.jf_START_LABEL).append_1(self.jf_stringUtil.toString_1($hashtable)).toString_0(), self, 'setLoadStateHashtable');
        $!jf_hashtable = $hashtable;
    }
    method getCurrentStateHashtable_0() {
        my $hashtable = self.jf_stdUtil.createHashtable_0();
        my $level = $!jf_gameLayerManager.getGameInfo_0().getCurrentLevel_0();
        $hashtable.put_2(JR.c('org::allbinary::game::GameInfo').jsget_LEVEL_NAME.toString_0(), JR.c('java::lang::Integer').toString_1($level));
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('End: ').append_1(self.jf_stringUtil.toString_1($hashtable)).toString_0(), self, 'getCurrentStateHashtable');
        return $hashtable;
    }
    method paintGameOver_1($graphics is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(self.jf_commonStrings.jf_NOT_IMPLEMENTED, self);
    }
    method draw_1($graphics is copy) {
        $!jf_colorFillPaintable.paint_1($graphics);
        $!jf_basicSetColorUtil.setBasicColorP_2($graphics, $!jf_gameLayerManager.getForegroundBasicColor_0());
        $!jf_gameSpecificPaintable.paint_1($graphics);
    }
    method clear_1($graphics is copy) {
        $!jf_colorFillPaintable.paint_1($graphics);
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $!jf_baseGameStatistics.nextRefresh_0();
        self.draw_1($graphics);
        $!jf_menuPaintable.paint_1($graphics);
        $!jf_progressPaintable.paint_1($graphics);
    }
    method paintThreed_1($graphics is copy) {
    }
    method processEndLevelIntermissionGameState_0() {
    }
    method nonBotPaint_1($graphics is copy) {
        $!jf_endGamePaintable.paint_1($graphics);
        $!jf_intermissionPaintable.paint_1($graphics);
        self.paintIntermission_1($graphics);
        $!jf_touchPaintable.paint_1($graphics);
    }
    method paintIntermission_1($graphics is copy) {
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
        $!jf_inputProcessor.keyPressedByDevice_2($keyCode, $deviceId);
    }
    method keyRepeatedByDevice_2($keyCode is copy, $deviceId is copy) {
        if ($!jf_isSingleKeyRepeatableProcessing) {
            $!jf_inputProcessor.keyPressedByDevice_2($keyCode, $deviceId);
        }
    }
    method keyReleasedByDevice_2($keyCode is copy, $deviceId is copy) {
        $!jf_inputProcessor.keyReleasedByDevice_3(self, $keyCode, $deviceId);
    }
    method handleRawKey_3($keyCode is copy, $deviceId is copy, $repeated is copy) {
    }
    method endProgress_1($isProgress is copy) {
        my $portion = 30;
        if (($isProgress && self.isMainCanvas_0())) {
            my $myCommandsFactory = JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').getInstance_0();
            my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
            $progressCanvas.start_0();
            self.getCustomCommandListener_0().commandAction_2($myCommandsFactory.jf_SET_DISPLAYABLE, $progressCanvas);
            $portion = 4;
        }
        return $portion;
    }
    method processPlayingGame_0() {
        $!jf_cheatProcessor.update_0();
        $!jf_sensorGameUpdateProcessor.getInputSensor_0().update_0();
        $!jf_gameInputProcessor.process_0();
        $!jf_gameLayerManager.process_0();
        $!jf_startIntermissionProcessor.process_0();
    }
    method threadInit_0() {
    }
    method processGame_0() {
        self.org::allbinary::canvas::RunnableCanvas::process_0();
        if (JR.c('org::allbinary::media::audio::AllBinaryMediaManager').update_0()) {
            if ((!$!jf_primaryPlayerQueue.process_0())) {
                $!jf_secondaryPlayerQueue.process_0();
            }
        }
        $!jf_mainStateProcessor.process_0();
        $!jf_menuInputProcessor.processInputList_0();
        $!jf_endGameProcessor.process_0();
        $!jf_baseGameStatistics.nextFrame_0();
    }
    method notifyDonePainting_0() {
        {;
            self.jf_threadObjectUtil.notifyObject_1(self);
        }
    }
    method shouldWait_0() {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if (JR.c('org::allbinary::AndroidUtil').isAndroid_0()) {
        } elsif ($features.isFeature_1($!jf_openGLFeatureFactory.jf_OPENGL_2D)) {
        } else {
            if ($features.isDefault_1($!jf_openGLFeatureFactory.jf_OPENGL)) {
                my $openGLImageSpecificFactory = JR.c('org::allbinary::image::opengles::OpenGLImageSpecificFactory').getInstance_0();
                while ($openGLImageSpecificFactory.jf_updating) {
                    JR.c('java::lang::Thread').sleep_1($!jf_YIELD_SLEEP);
                }
            }
        }
    }
    method run_0() {
        {
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START_RUNNABLE, self, self.jf_commonStrings.jf_RUN);
            my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
            $progressCanvas.addNormalPortion_2(50, 'Game Thread');
            self.setCurrentThread_0();
            self.setRunning_1(True);
            if ((JR.same(self.getCustomCommandListener_0(), JR.c('javax::microedition::lcdui::NullCommandListener').jsget_NULL_COMMAND_LISTENER))) {
                JR.c('java::lang::Thread').sleep_1($!jf_YIELD_SLEEP);
            }
            self.shouldWait_0();
            self.threadInit_0();
            if ((JR.same(self.getCustomCommandListener_0(), JR.c('javax::microedition::lcdui::NullCommandListener').jsget_NULL_COMMAND_LISTENER))) {
                JR.c('java::lang::Thread').sleep_1($!jf_YIELD_SLEEP);
            }
            self.open_0();
            my $gameAdState = $!jf_gameAdStateFactory.getCurrentInstance_0();
            $gameAdState.init_0();
            $gameAdState.setGameIsReady_1(True);
            $!jf_gameBehavior.run_1(self);
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_END_RUNNABLE, self, self.jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN127997 = JR.caught($_);
                if (JR.instanceOf($jcaughtN127997, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN127997;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN127997);
                }
            } }
        }
    }
    method run2_0() {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if (($features.isDefault_1($!jf_openGLFeatureFactory.jf_OPENGL_AS_GAME_THREAD) || JR.c('org::allbinary::J2MEUtil').isHTML_0())) {
            if ($features.isDefault_1($!jf_openGLFeatureFactory.jf_OPENGL_AS_GAME_THREAD)) {
                self.jf_logUtil.putF_3($!jf_openGLFeatureFactory.jf_OPENGL_AS_GAME_THREAD.getName_0(), self, self.jf_commonStrings.jf_RUN);
            }
            if (JR.c('org::allbinary::J2MEUtil').isHTML_0()) {
                self.jf_logUtil.putF_3(JR.c('org::allbinary::graphics::GraphicsStrings').getInstance_0().jf_HTML, self, self.jf_commonStrings.jf_RUN);
            }
            my $currentDisplayableFactory = JR.c('org::allbinary::graphics::opengles::CurrentDisplayableFactory').getInstance_0();
            $currentDisplayableFactory.setRunnable_1($!jf_gameRunnable);
            $currentDisplayableFactory.setDisplayable_1(self);
            JR.c('org::allbinary::graphics::opengles::OpenGLThreadUtil').getInstance_0().onResume_0();
        } elsif ($features.isDefault_1($!jf_openGLFeatureFactory.jf_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) {
            self.jf_logUtil.putF_3($!jf_openGLFeatureFactory.jf_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName_0(), self, self.jf_commonStrings.jf_RUN);
            JR.c('org::allbinary::graphics::opengles::OpenGLThreadUtil').getInstance_0().onResume_0();
            while (self.isRunning_0()) {
                self.run3_0();
            }
            self.end_0();
        } else {
            self.jf_logUtil.putF_3('this thread', self, self.jf_commonStrings.jf_RUN);
            while (self.isRunning_0()) {
                self.run3_0();
            }
            self.end_0();
        }
    }
    method run3_0() {
        self.jf_loopTimeHelper.setStartTime_1($!jf_gameTickTimeDelayHelper.setStartTime_0());
        $!jf_gameTickDisplayInfoSingleton.update_0();
        self.processGame_0();
        self.processLoopSleep_0();
    }
    method setRunning_1($running is copy) {
        self.org::allbinary::canvas::RunnableCanvas::setRunning_1($running);
        {
            my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
            if ($running) {
            } else {
                if (($features.isDefault_1($!jf_openGLFeatureFactory.jf_OPENGL) || JR.c('org::allbinary::game::layer::SWTUtil').jsget_isSWT)) {
                    if ((!JR.same($!jf_gameLayerManager.getGameInfo_0().getGameType_0(), $!jf_gameTypeFactory.jf_BOT))) {
                        my $currentDisplayableFactory = JR.c('org::allbinary::graphics::opengles::CurrentDisplayableFactory').getInstance_0();
                        $currentDisplayableFactory.clearRunnable_0();
                    }
                    self.end_0();
                }
            }
            CATCH { default {
                my $jcaughtN129726 = JR.caught($_);
                if (JR.instanceOf($jcaughtN129726, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN129726;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_SET_RUNNING, $e);
                } else {
                    JR.throw($jcaughtN129726);
                }
            } }
        }
    }
    method end_0() {
        $!jf_screenCapture.endRecording_0();
        $!jf_baseGameStatistics.add_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_baseGameStatistics.toString_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE).toString_0());
        $!jf_baseGameStatistics.init_0();
        $!jf_gameKeyEventHandler.removeListener_1($!jf_cheatProcessor);
        self.close_0();
        self.removeAllGameKeyInputListeners_0();
        self.endGameThread_0();
    }
    method endGameThread_0() {
        JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler').getInstance_0().removeListener_1(self);
        JR.c('org::allbinary::game::displayable::GameLevelDisplayChangeEventListenersFactory').getInstance_0().clear_0();
        my $gameAdState = $!jf_gameAdStateFactory.getCurrentInstance_0();
        $gameAdState.notPlayingAdState_0();
    }
    method createHighScore_1($score is copy) {
        my $gameInfo = $!jf_gameLayerManager.getGameInfo_0();
        return JR.c('org::allbinary::game::score::HighScore').new.jinit_HighScore_4(0, 'NONE', JR.c('org::allbinary::game::GameInfo').new.jinit_GameInfo_5($gameInfo.getGameType_0(), $gameInfo.getGameMode_0(), JR.c('org::allbinary::game::PlayerTypesFactory').getInstance_0().jf_PLAYER_TYPE_ONE, 0, 0), $score);
    }
    method setHighScore_5($abeClientInformation is copy, $name is copy, $score is copy, $autoSubmit is copy, $isLast is copy) {
        $!jf_gameBehavior.setHighScore_6($abeClientInformation, self, $name, $score, $autoSubmit, $isLast);
    }
    method setHighScore2_5($abeClientInformation is copy, $name is copy, $score is copy, $autoSubmit is copy, $isLast is copy) {
        my $highScore = self.createHighScore_1($score);
        my $textBox = JR.c('org::allbinary::game::score::displayable::HighScoreTextBox').new.jinit_HighScoreTextBox_9($!jf_highScoresFactoryInterface, $!jf_highScoresHelper, $abeClientInformation, $!jf_gameLayerManager.getGameInfo_0(), self.getCustomCommandListener_0(), $name, $highScore, $!jf_gameLayerManager.getBackgroundBasicColor_0(), $!jf_gameLayerManager.getForegroundBasicColor_0());
        if ($isLast) {
            self.getCustomCommandListener_0().commandAction_2(JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_SET_MENU_DISPLAYABLE, $textBox);
        }
        if ($autoSubmit) {
            JR.c('org::allbinary::thread::SecondaryThreadPool').getInstance_0().runTask_1(JR.c('org::allbinary::game::displayable::canvas::SaveHighScoreRunnable').new.jinit_SaveHighScoreRunnable_2($isLast, $textBox));
        }
    }
    method getGameStateTimeHelper_0() {
        return $!jf_gameStateTimeHelper;
    }
    method setInitialized_1($initialized is copy) {
        $!jf_initialized = $initialized;
    }
    method isInitialized_0() {
        return $!jf_initialized;
    }
    method getSourceId_0() {
        return $jsf_AllBinaryGameCanvas__id;
    }
    method setProgressPaintable_1($paintable is copy) {
        $!jf_progressPaintable = $paintable;
    }
    method getStartIntermissionInterface_0() {
        return $!jf_startIntermissionInterface;
    }
    method getEndLevelIntermissionInterface_0() {
        return $!jf_endLevelIntermissionInterface;
    }
    method setTouchPaintableP_1($paintable is copy) {
        $!jf_touchPaintable = $paintable;
    }
    method getTouchPaintableP_0() {
        return $!jf_touchPaintable;
    }
    method setEndGamePaintable_1($endGamePaintable is copy) {
        $!jf_endGamePaintable = $endGamePaintable;
    }
    method getEndGamePaintable_0() {
        return $!jf_endGamePaintable;
    }
    method setIntermissionPaintable_1($intermissionPaintable is copy) {
        $!jf_intermissionPaintable = $intermissionPaintable;
    }
    method getIntermissionPaintable_0() {
        return $!jf_intermissionPaintable;
    }
    method getEndGameInfoP_0() {
        return $!jf_endGameInfo;
    }
    method setHighScoresPaintable_1($highScoresPaintable is copy) {
        $!jf_highScoresPaintable = $highScoresPaintable;
    }
    method getHighScoresPaintable_0() {
        return $!jf_highScoresPaintable;
    }
    method getRealHighScoresPaintable_0() {
        return $!jf_realHighScoresPaintable;
    }
    method clearPlayerGameInputList_0() {
        my $playerGameInput = Any;
        {
            my $index = JR.i32($!jf_localPlayerGameInputList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $playerGameInput = $!jf_localPlayerGameInputList.get_1($index);
            $!jf_gameKeyEventHandler.removeListener_1($playerGameInput);
        }
        }
        $!jf_localPlayerGameInputList.clear_0();
    }
    method addPlayerGameInput_1($playerGameInput is copy) {
        $!jf_localPlayerGameInputList.add_1($playerGameInput);
    }
    method setMenuInputProcessor_1($menuInputProcessor is copy) {
        $!jf_menuInputProcessor = $menuInputProcessor;
    }
    method getMenuInputProcessor_0() {
        return $!jf_menuInputProcessor;
    }
    method getMenuForm_0() {
        return $!jf_menuForm;
    }
    method setMenuForm_1($menuForm is copy) {
        $!jf_menuForm = $menuForm;
    }
    method getStartLevel_0() {
        return $!jf_startLevel;
    }
    method setStartLevel_1($startLevel is copy) {
        $!jf_startLevel = $startLevel;
    }
    method setTouchButtonsPaintable_1($touchButtonsPaintable is copy) {
        $!jf_touchButtonsPaintable = $touchButtonsPaintable;
    }
    method getTouchButtonsPaintable_0() {
        return $!jf_touchButtonsPaintable;
    }
    method setGameInputProcessor_1($gameInputProcessor is copy) {
        $!jf_gameInputProcessor = $gameInputProcessor;
    }
    method getGameInputProcessor_0() {
        return $!jf_gameInputProcessor;
    }
    method setEndGameProcessor_1($endGameProcessor is copy) {
        $!jf_endGameProcessor = $endGameProcessor;
    }
    method getEndGameProcessor_0() {
        return $!jf_endGameProcessor;
    }
    method setEndGameStatePaintable_1($endGameStatePaintable is copy) {
        $!jf_endGameStatePaintable = $endGameStatePaintable;
    }
    method getEndGameStatePaintable_0() {
        return $!jf_endGameStatePaintable;
    }
    method setNonBotPaintableP_1($nonBotPaintable is copy) {
        $!jf_nonBotPaintable = $nonBotPaintable;
    }
    method getNonBotPaintableP_0() {
        return $!jf_nonBotPaintable;
    }
    method setStartIntermissionPaintable_1($startIntermissionPaintable is copy) {
        $!jf_startIntermissionPaintable = $startIntermissionPaintable;
    }
    method getStartIntermissionPaintable_0() {
        return $!jf_startIntermissionPaintable;
    }
    method setMainStateProcessor_1($mainStateProcessor is copy) {
        $!jf_mainStateProcessor = $mainStateProcessor;
    }
    method getMainStateProcessor_0() {
        return $!jf_mainStateProcessor;
    }
    method setProcessGameProcessor_1($processGameProcessor is copy) {
        $!jf_processGameProcessor = $processGameProcessor;
    }
    method getProcessGameProcessor_0() {
        return $!jf_processGameProcessor;
    }
    method setOpenMenuPaintable_1($openMenuPaintable is copy) {
        $!jf_openMenuPaintable = $openMenuPaintable;
    }
    method getOpenMenuPaintable_0() {
        return $!jf_openMenuPaintable;
    }
    method setPopupMenuInputProcessor_1($popupMenuInputProcessor is copy) {
        $!jf_popupMenuInputProcessor = $popupMenuInputProcessor;
    }
    method getPopupMenuInputProcessor_0() {
        return $!jf_popupMenuInputProcessor;
    }
    method getSensorGameUpdateProcessor_0() {
        return $!jf_sensorGameUpdateProcessor;
    }
    method getRawGameInputProcessor_0() {
        return $!jf_rawGameInputProcessor;
    }
    method getRawInputProcessor_0() {
        return $!jf_rawInputProcessor;
    }
    method setInputProcessor_1($inputProcessor is copy) {
        $!jf_inputProcessor = $inputProcessor;
    }
    method getInputProcessor_0() {
        return $!jf_inputProcessor;
    }
    method setMenuPaintable_1($menuPaintable is copy) {
        $!jf_menuPaintable = $menuPaintable;
    }
    method getMenuPaintable_0() {
        return $!jf_menuPaintable;
    }
    method setFormPaintable_1($formPaintable is copy) {
        $!jf_formPaintable = $formPaintable;
    }
    method getFormPaintable_0() {
        return $!jf_formPaintable;
    }
    method setGameSpecificPaintableP_1($gameSpecificPaintable is copy) {
        $!jf_gameSpecificPaintable = $gameSpecificPaintable;
    }
    method getGameSpecificPaintableP_0() {
        return $!jf_gameSpecificPaintable;
    }
    method isSingleThread_0() {
        return (JR.c('org::allbinary::graphics::opengles::OpenGLFeatureUtil').getInstance_0().isAnyThreed_0() || JR.c('org::allbinary::game::layer::SWTUtil').jsget_isSWT);
    }
    method isRunningInAnotherThread_0() {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
        if ($features.isDefault_1($openGLFeatureFactory.jf_OPENGL_AS_GAME_THREAD)) {
            return True;
        } else {
            return self.isRunning_0();
        }
    }
    method getType_0() {
        return $jsf_AllBinaryGameCanvas__TYPE;
    }
    method getTitle_0() {
        return self.org::allbinary::canvas::RunnableCanvas::getTitle_0();
    }
    method isPaused_0() {
        return self.org::allbinary::canvas::RunnableCanvas::isPaused_0();
    }
}


JR.register('org::allbinary::game::displayable::canvas::AllBinaryGameCanvas', org::allbinary::game::displayable::canvas::AllBinaryGameCanvas);


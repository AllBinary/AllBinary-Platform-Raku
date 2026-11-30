# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::RunnableCanvas;
need org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface;
need org::allbinary::game::displayable::canvas::MenuListener;
need org::allbinary::graphics::displayable::event::DisplayChangeEventListener;
my $jci_StartCanvas;
my $jsf_StartCanvas__id = 0;
my $jsf_StartCanvas__BOT_GAME_STATS = 'Bot Game Statistics: ';

class org::allbinary::game::displayable::canvas::StartCanvas is org::allbinary::canvas::RunnableCanvas does org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface does org::allbinary::game::displayable::canvas::MenuListener does org::allbinary::graphics::displayable::event::DisplayChangeEventListener {
    has $.jf_basicColorFactory is rw = Any;
    has $.jf_features is rw = Any;
    has $.jf_openGLFeatureFactory is rw = Any;
    has $.jf_myCommandsFactory is rw = Any;
    has $.jf_gameAdStateFactory is rw = Any;
    has $.jf_gameStateFactory is rw = Any;
    has $.jf_gameInputStrings is rw = Any;
    has $.jf_formUtil is rw = Any;
    has $.jf_basicGameDemoPaintable is rw = Any;
    has $.jf_specialAnimationInterface is rw = Any;
    has $.jf_paintedSpecialAnimationInterface is rw = Any;
    has $.jf_fullScreenUtil is rw = Any;
    has $.jf_highScoresHelper is rw = Any;
    has $.jf_realHighScoresPaintable is rw = Any;
    has $.jf_highScoresPaintable is rw = Any;
    has $.jf_state is rw = 0;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_highScoresFactoryInterface is rw = Any;
    has $.jf_menuInputProcessor is rw = Any;
    has $.jf_menuForm is rw = Any;
    has $.jf_gameInitializationInterfaceFactoryInterface is rw = Any;
    has $.jf_initialized is rw = False;
    has $.jf_defaultPaintableInterface is rw = Any;
    has $.jf_paintableInterface is rw = Any;
    has $.jf_overlayPaintable is rw = Any;
    has $.jf_tempWait is rw = 0;
    has $.jf_inputToGameKeyMapping is rw = Any;
    has $.jf_gameRunnable is rw = Any;
    has $.jf_progressPaintable is rw = Any;
    has $.jf_isSingleKeyRepeatableProcessing is rw = False;
    has $.jf_NONE is rw = Any;
    has $.jf_gameKeyEventFactory is rw = Any;
    has $.jf_SET_STATE is rw = Any;
    has $.jf_baseGameStatistics is rw = Any;

    submethod TWEAK() { $jci_StartCanvas or org::allbinary::game::displayable::canvas::StartCanvas.jclinit; }

    method jclinit() {
        return if $jci_StartCanvas;
        $jci_StartCanvas = True;
        org::allbinary::canvas::RunnableCanvas.jclinit;
    }
    method jsget_id() is rw { $jci_StartCanvas or org::allbinary::game::displayable::canvas::StartCanvas.jclinit; $jsf_StartCanvas__id }
    method jsget_BOT_GAME_STATS() is rw { $jci_StartCanvas or org::allbinary::game::displayable::canvas::StartCanvas.jclinit; $jsf_StartCanvas__BOT_GAME_STATS }

    method initFields_StartCanvas() {
        $!jf_basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        $!jf_openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
        $!jf_myCommandsFactory = JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').getInstance_0();
        $!jf_gameAdStateFactory = JR.c('org::allbinary::business::advertisement::GameAdStateFactory').getInstance_0();
        $!jf_gameStateFactory = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0();
        $!jf_gameInputStrings = JR.c('org::allbinary::game::input::GameInputStrings').getInstance_0();
        $!jf_formUtil = JR.c('org::allbinary::game::displayable::canvas::FormUtil').getInstance_0();
        $!jf_basicGameDemoPaintable = JR.c('org::allbinary::graphics::paint::StatePaintableFactory').getInstance_0();
        $!jf_specialAnimationInterface = JR.c('org::allbinary::animation::special::SpecialAnimation').getInstance_0();
        $!jf_paintedSpecialAnimationInterface = JR.c('org::allbinary::animation::special::SpecialAnimation').getInstance_0();
        $!jf_fullScreenUtil = JR.c('org::allbinary::canvas::FullScreenUtil').getInstance_0();
        $!jf_highScoresHelper = JR.c('org::allbinary::game::score::HighScoresHelper').new.jinit_HighScoresHelper_0();
        $!jf_realHighScoresPaintable = JR.c('org::allbinary::game::score::HighScoresPaintable').new.jinit_HighScoresPaintable_0();
        $!jf_highScoresPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_state = 0;
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(6000);
        $!jf_menuInputProcessor = JR.c('org::allbinary::game::displayable::canvas::NoMenuInputProcessor').getInstance_0();
        $!jf_menuForm = JR.c('org::allbinary::graphics::form::ScrollSelectionForm').getNullScrollSelectionForm_0();
        $!jf_defaultPaintableInterface = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_paintableInterface = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_tempWait = JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').getInstance_0().jf_WAIT;
        $!jf_inputToGameKeyMapping = JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0();
        $!jf_gameRunnable = JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').getInstance_0();
        $!jf_progressPaintable = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getLazyInstance_0();
        $!jf_isSingleKeyRepeatableProcessing = $!jf_features.isFeature_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_SINGLE_KEY_REPEAT_PRESS);
        $!jf_NONE = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0().jf_NONE;
        $!jf_gameKeyEventFactory = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0();
        $!jf_SET_STATE = 'setState';
        $!jf_baseGameStatistics = JR.c('org::allbinary::canvas::GameStatisticsFactory').getInstance_0();
        self;
    }
    method jinit_StartCanvas_7($abeClientInformation is copy, $commandListener is copy, $highScoresFactoryInterface is copy, $paintable is copy, $overlayPaintable is copy, $gameInitializationInterfaceFactoryInterface is copy, $isContinue is copy) {
        self.jinit_RunnableCanvas_3($commandListener, JR.c('org::allbinary::graphics::opengles::CurrentDisplayableFactory').getInstance_0().jf_DEFAULT_CHILD_NAME_LIST, True);
        self.initFields_StartCanvas();
        self.setWait_1(JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').getInstance_0().jf_WAIT);
        $!jf_gameInitializationInterfaceFactoryInterface = $gameInitializationInterfaceFactoryInterface;
        JR.c('org::allbinary::game::init::GameInitializationUtil').getInstance_0().initDemo_3($abeClientInformation, self, $gameInitializationInterfaceFactoryInterface);
        JR.c('org::allbinary::graphics::ResizableListenerHandler').getInstance_0().fireEvent_1(False);
        $!jf_overlayPaintable = $overlayPaintable;
        $!jf_highScoresFactoryInterface = $highScoresFactoryInterface;
        self.setDefaultPaintableInterface_1($paintable);
        self.setPaintableInterface_1(self.getDefaultPaintableInterface_0());
        if ($isContinue) {
            self.addCommand_1(JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_CONTINUE_COMMAND);
        }
        if (JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0().isChangedFeature_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0().jf_SOUND)) {
            self.mediaInit_0();
        }
        JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler').getInstance_0().addListenerInterface_1(self);
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onDisplayChangeEvent_1($displayChangeEvent is copy) {
        {
            my $scrollSelectionForm = self.getMenuForm_0();
            if ((($scrollSelectionForm).defined)) {
                my $formType = JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0().getFormType_0();
                my $rectangle = $!jf_formUtil.createFormRectangle_0();
                $scrollSelectionForm.init_2($rectangle, $formType);
            }
            $!jf_overlayPaintable.init_0();
            CATCH { default {
                my $jcaughtN99397 = JR.caught($_);
                if (JR.instanceOf($jcaughtN99397, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN99397;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_canvasStrings.jf_ON_DISPLAY_CHANGE_EVENT, $e);
                } else {
                    JR.throw($jcaughtN99397);
                }
            } }
        }
    }
    method getCustomCommands_0() {
        my $gameCommandsFactory = JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0();
        if (JR.c('org::allbinary::J2MEUtil').isHTML_0()) {
            my $commandArray = [$gameCommandsFactory.jf_START_COMMAND, JR.c('org::allbinary::game::score::HighScoreCommands').getInstance_0().jf_DISPLAY, JR.c('org::allbinary::game::displayable::canvas::GameInputMappingCanvas').jsget_DISPLAY, $gameCommandsFactory.jf_DISPLAY_ABOUT,];
            return $commandArray;
        } else {
            my $commandList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $commandList.add_1($gameCommandsFactory.jf_START_COMMAND);
            my $inApplicationPurchaseFactory = JR.c('org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory').getInstance_0();
            if ($inApplicationPurchaseFactory.isEnabled_0()) {
                my $list = JR.c('org::allbinary::logic::system::security::licensing::LockableFeatureFactory').getInstance_0().getList_0();
                if ((($list.size_0() > 0) && (!$inApplicationPurchaseFactory.isPurchased_1($list.get_1(0))))) {
                    $commandList.add_1($gameCommandsFactory.jf_BUY_COMMAND);
                }
            }
            $commandList.add_1(JR.c('org::allbinary::game::score::HighScoreCommands').getInstance_0().jf_DISPLAY);
            {
                my $isOverScan = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0().isOverScan_0();
                if (JR.c('org::allbinary::game::layer::SWTUtil').jsget_isSWT) {
                    $commandList.add_1(JR.c('org::allbinary::game::displayable::canvas::GameInputMappingCanvas').jsget_DISPLAY);
                } elsif ((!$isOverScan)) {
                    $commandList.add_1($gameCommandsFactory.jf_DISPLAY_OPTIONS);
                    $commandList.add_1($gameCommandsFactory.jf_DISPLAY_LOAD_FORM);
                    $commandList.add_1(JR.c('org::allbinary::game::displayable::canvas::GameInputMappingCanvas').jsget_DISPLAY);
                }
                CATCH { default {
                    my $jcaughtN100278 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN100278, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN100278;
                    } else {
                        JR.throw($jcaughtN100278);
                    }
                } }
            }
            $commandList.add_1($gameCommandsFactory.jf_DISPLAY_ABOUT);
            my $commandArray = $commandList.toArray_0();
            return $commandArray;
        }
    }
    method initCommands_1($cmdListener is copy) {
        self.removeAllCommands_0();
        my $commandArray = self.getCustomCommands_0();
        my $size = $commandArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            self.addCommand_1($commandArray[$index]);
        }
        }
        JR.c('org::allbinary::canvas::CustomGameMenuUtil').add_1(self);
        self.setCommandListener_1($cmdListener);
    }
    method initPostPaint_0() {
    }
    method mediaInit_0() {
        JR.c('org::allbinary::media::audio::AllBinaryMediaManager').init_1(JR.c('org::allbinary::media::audio::EarlySoundsFactory').getInstance_0());
    }
    method itemStateChanged_1($item is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(self.jf_commonStrings.jf_NOT_IMPLEMENTED, self);
    }
    method initMenu_0() {
        self.close_0();
        self.open_0();
    }
    method open_0() {
        JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').getInstance_0().addListenerInterface_1(self.getMenuInputProcessor_0());
        JR.c('org::allbinary::game::input::event::GameKeyEventHandler').getInstance_0().addListener_1(self.getMenuInputProcessor_0());
    }
    method close_0() {
        JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').getInstance_0().removeListener_1(self.getMenuInputProcessor_0());
        JR.c('org::allbinary::game::input::event::GameKeyEventHandler').getInstance_0().removeListener_1(self.getMenuInputProcessor_0());
    }
    method getSourceId_0() {
        return $jsf_StartCanvas__id;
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
        self.addGameKeyEvent_2($keyCode, False);
    }
    method keyReleasedByDevice_2($keyCode is copy, $deviceId is copy) {
        self.removeGameKeyEvent_2($keyCode, False);
    }
    method keyRepeatedByDevice_2($keyCode is copy, $deviceId is copy) {
        if ($!jf_isSingleKeyRepeatableProcessing) {
            self.addGameKeyEvent_2($keyCode, True);
        }
    }
    method addGameKeyEvent_2($keyCode is copy, $repeated is copy) {
        {
            my $gameKey = $!jf_inputToGameKeyMapping.getInstanceForCanvas_2(self, $keyCode);
            if ((!JR.same($gameKey, $!jf_NONE))) {
                my $gameKeyEvent = $!jf_gameKeyEventFactory.getInstanceForInput_2(self, $gameKey);
                JR.c('org::allbinary::game::input::event::DownGameKeyEventHandler').getInstance_0().fireEvent_1($gameKeyEvent);
            } else {
                self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_gameInputStrings.jf_NO_KEY).appendint_1($keyCode).toString_0(), self, $!jf_gameInputStrings.jf_ADD_KEY_EVENT);
            }
            CATCH { default {
                my $jcaughtN102590 = JR.caught($_);
                if (JR.instanceOf($jcaughtN102590, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN102590;
            self.jf_logUtil.put_4('Key Event Error', self, $!jf_gameInputStrings.jf_ADD_KEY_EVENT, $e);
                } else {
                    JR.throw($jcaughtN102590);
                }
            } }
        }
    }
    method removeGameKeyEvent_2($keyCode is copy, $repeated is copy) {
        {
            my $gameKey = $!jf_inputToGameKeyMapping.getInstanceForCanvas_2(self, $keyCode);
            if ((!JR.same($gameKey, $!jf_NONE))) {
                my $gameKeyEvent = $!jf_gameKeyEventFactory.getInstanceForInput_2(self, $gameKey);
                JR.c('org::allbinary::game::input::event::UpGameKeyEventHandler').getInstance_0().fireEvent_1($gameKeyEvent);
            } else {
                self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_gameInputStrings.jf_NO_KEY).appendint_1($keyCode).toString_0(), self, $!jf_gameInputStrings.jf_REMOVE_KEY_EVENT);
            }
            CATCH { default {
                my $jcaughtN103076 = JR.caught($_);
                if (JR.instanceOf($jcaughtN103076, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN103076;
            self.jf_logUtil.put_4('Key Event Error', self, $!jf_gameInputStrings.jf_REMOVE_KEY_EVENT, $e);
                } else {
                    JR.throw($jcaughtN103076);
                }
            } }
        }
    }
    method pause_0() {
        self.close_0();
        self.setPaused_1(True);
    }
    method unPause_0() {
        self.open_0();
        self.setPaused_1(False);
    }
    method isPausable_0() {
        if ((JR.same(JR.c('org::allbinary::graphics::opengles::CurrentDisplayableFactory').getInstance_0().getUsedRunnable_0(), JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').getInstance_0()))) {
            return True;
        } else {
            return False;
        }
    }
    method isGameOver_0() {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED).append_1(' since not a game').toString_0(), self, 'isGameOver');
        return False;
    }
    method setLoadStateHashtable_1($hashtable is copy) {
        self.jf_logUtil.putF_3('Trying to continue a demo lol - only continue a game canvas not the demo', self, 'setLoadStateHashtable');
    }
    method getLoadStateHashtable_0() {
        self.jf_logUtil.putF_3('Trying to continue a demo lol - only continue a game canvas not the demo', self, 'getLoadStateHashtable');
        return self.jf_stdUtil.jf_NULL_TABLE;
    }
    method getCurrentStateHashtable_0() {
        self.jf_logUtil.putF_3('Trying to save the AI lol', self, 'getCurrentStateHashtable');
        return self.jf_stdUtil.jf_NULL_TABLE;
    }
    method setHighScoreSubmitted_1($isNotUsed is copy) {
    }
    method paint_1($graphics is copy) {
        $!jf_paintableInterface.paint_1($graphics);
        $!jf_paintedSpecialAnimationInterface.paintXY_3($graphics, 0, 0);
        $!jf_highScoresPaintable.paint_1($graphics);
        self.getBasicGameDemoPaintable_0().paint_1($graphics);
        $!jf_overlayPaintable.paint_1($graphics);
        $!jf_progressPaintable.paint_1($graphics);
    }
    method paintThreed_1($graphics is copy) {
        $!jf_paintableInterface.paintThreed_1($graphics);
        $!jf_paintedSpecialAnimationInterface.paintThreedXYZ_4($graphics, 0, 0, 0);
    }
    method processGameOver_0() {
        self.jf_logUtil.putF_3('Not Implemented since not a game', self, 'setGameOver');
    }
    method demoStateChange_0() {
        my $newState = JR.i32($!jf_state + 1);
        if (($newState > 2)) {
            $newState = 0;
        } elsif (($newState == 2)) {
            if ((!$!jf_highScoresHelper.isAnyHighScores_0())) {
                $newState = 0;
            } else {
                my $highScores = $!jf_highScoresHelper.getNextHighScores_0();
                if ((JR.same($highScores, JR.c('org::allbinary::game::score::NullHighScoresSingletonFactory').getInstance_0()))) {
                    $newState = 0;
                } else {
                    self.getRealHighScoresPaintable_0().setHighScores_1($highScores);
                }
            }
        }
        self.setState_1($newState);
        self.updateDemoState_0();
    }
    method updateDemoState_0() {
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().createInstance_1($!jf_state).toString_0(), self, $!jf_SET_STATE);
        self.getBasicGameDemoPaintable_0().setState_1($!jf_state);
        if (($!jf_state == 0)) {
            $!jf_highScoresPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
            $!jf_paintedSpecialAnimationInterface = self.getSpecialAnimationInterface_0();
            self.getSpecialAnimationInterface_0().reset_0();
        } elsif (($!jf_state == 1)) {
            $!jf_paintedSpecialAnimationInterface = JR.c('org::allbinary::animation::special::SpecialAnimation').getInstance_0();
        } elsif (($!jf_state == 2)) {
            $!jf_highScoresPaintable = self.getRealHighScoresPaintable_0();
        }
        my $gameAdState = $!jf_gameAdStateFactory.getCurrentInstance_0();
        $gameAdState.processPageAdState_0();
    }
    method getNextRandom_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method createGameLayerManager_1($randomValue is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method createRunnable_1($randomLevel is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method createCanvas_0() {
        $!jf_highScoresPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        my $randomLevel = self.getNextRandom_0();
    }
    method start_0() {
    }
    method preDemoProcess_0() {
        $!jf_overlayPaintable.update_0();
    }
    method process_0() {
        self.getMenuInputProcessor_0().processInputList_0();
        self.preDemoProcess_0();
        if (($!jf_state == 0)) {
            my $indexedAnimationBehavior = self.getSpecialAnimationInterface_0().getAnimationBehavior_0();
            if (($indexedAnimationBehavior.jf_loopIndex < 1)) {
                $!jf_timeDelayHelper.setStartTimeTNT_0();
            }
            my $demoGameMidlet = self.getCustomCommandListener_0();
        }
    }
    method startDemoGame_0() {
    }
    method processGame_0() {
        $!jf_gameRunnable.run_0();
        $!jf_specialAnimationInterface.nextFrame_0();
        self.process_0();
    }
    method run_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START_RUNNABLE, self, self.jf_commonStrings.jf_RUN);
        {
            my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
            $progressCanvas.addNormalPortion_2(50, 'Demo Thread');
            self.setCurrentThread_0();
            self.setRunning_1(True);
            if ($!jf_features.isFeature_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_LOAD_ONDEMAND)) {
                $progressCanvas.end_0();
            } else {
                $progressCanvas.addNormalPortion_2(50, 'Demo Thread Running');
            }
            $!jf_fullScreenUtil.initOnRun_2(self, self.getCustomCommandListener_0());
            self.initMenu_0();
            self.initPostPaint_0();
            self.updateDemoState_0();
            if ($!jf_features.isDefault_1($!jf_openGLFeatureFactory.jf_OPENGL_AS_GAME_THREAD)) {
                JR.c('org::allbinary::graphics::opengles::OpenGLThreadUtil').getInstance_0().onResume_0();
            }
            if (($!jf_features.isDefault_1($!jf_openGLFeatureFactory.jf_OPENGL_AS_GAME_THREAD) || JR.c('org::allbinary::J2MEUtil').isHTML_0())) {
            } else {
                while (self.isRunning_0()) {
                    self.jf_loopTimeHelper.setStartTimeTNT_0();
                    self.processGame_0();
                    self.processLoopSleep_0();
                }
                self.end_0();
            }
            CATCH { default {
                my $jcaughtN106809 = JR.caught($_);
                if (JR.instanceOf($jcaughtN106809, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN106809;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN106809);
                }
            } }
        }
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_END_RUNNABLE, self, self.jf_commonStrings.jf_RUN);
    }
    method setRunning_1($running is copy) {
        self.org::allbinary::canvas::RunnableCanvas::setRunning_1($running);
        {
            if (((($!jf_features.isDefault_1($!jf_openGLFeatureFactory.jf_OPENGL) || JR.c('org::allbinary::J2MEUtil').isHTML_0())) && (!$running))) {
                my $currentDisplayableFactory = JR.c('org::allbinary::graphics::opengles::CurrentDisplayableFactory').getInstance_0();
                $currentDisplayableFactory.clearRunnable_0();
                self.end_0();
            }
            CATCH { default {
                my $jcaughtN107635 = JR.caught($_);
                if (JR.instanceOf($jcaughtN107635, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN107635;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_SET_RUNNING, $e);
                } else {
                    JR.throw($jcaughtN107635);
                }
            } }
        }
    }
    method end_0() {
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        $!jf_baseGameStatistics.add_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($jsf_StartCanvas__BOT_GAME_STATS).append_1($!jf_baseGameStatistics.toString_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE).toString_0());
        $!jf_baseGameStatistics.init_0();
        if ($!jf_features.isFeature_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_LOAD_ONDEMAND)) {
            $progressCanvas.start_0();
        }
        self.jf_logUtil.putF_3('Demo End', self, self.jf_commonStrings.jf_RUN);
        self.close_0();
        JR.c('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler').getInstance_0().removeListener_1(self);
    }
    method setGameState_1($gameState is copy) {
    }
    method getGameState_0() {
        return $!jf_gameStateFactory.jf_PLAYING_GAME_STATE;
    }
    method getState_0() {
        return $!jf_state;
    }
    method setState_1($state is copy) {
        $!jf_state = $state;
    }
    method isHighScoreSubmitted_0() {
        self.jf_logUtil.putF_3('Wow the AI got a high score!', self, 'isHighScoreSubmitted');
        return False;
    }
    method getRealHighScoresPaintable_0() {
        return $!jf_realHighScoresPaintable;
    }
    method setSpecialAnimationInterface_1($specialAnimationInterface is copy) {
        $specialAnimationInterface.setFrame_1(0);
        $!jf_specialAnimationInterface = $specialAnimationInterface;
    }
    method getSpecialAnimationInterface_0() {
        return $!jf_specialAnimationInterface;
    }
    method setPaintableInterface_1($paintableInterface is copy) {
        $!jf_paintableInterface = $paintableInterface;
    }
    method getPaintableInterface_0() {
        return $!jf_paintableInterface;
    }
    method setDefaultPaintableInterface_1($defaultPaintableInterface is copy) {
        $!jf_defaultPaintableInterface = $defaultPaintableInterface;
    }
    method getDefaultPaintableInterface_0() {
        return $!jf_defaultPaintableInterface;
    }
    method getHighScoresFactoryInterface_0() {
        return $!jf_highScoresFactoryInterface;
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
    method isInitialized_0() {
        return $!jf_initialized;
    }
    method getOverlayPaintable_0() {
        return $!jf_overlayPaintable;
    }
    method setBasicGameDemoPaintable_1($basicGameDemoPaintable is copy) {
        $!jf_basicGameDemoPaintable = $basicGameDemoPaintable;
    }
    method getBasicGameDemoPaintable_0() {
        return $!jf_basicGameDemoPaintable;
    }
    method setTempWait_1($tempWait is copy) {
        $!jf_tempWait = $tempWait;
    }
    method getTempWait_0() {
        return $!jf_tempWait;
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
    method getGameInitializationInterfaceFactoryInterface_0() {
        return $!jf_gameInitializationInterfaceFactoryInterface;
    }
    method getTitle_0() {
        return self.org::allbinary::canvas::RunnableCanvas::getTitle_0();
    }
    method isPaused_0() {
        return self.org::allbinary::canvas::RunnableCanvas::isPaused_0();
    }
    method getType_0() {
        return self.org::allbinary::canvas::RunnableCanvas::getType_0();
    }
}


JR.register('org::allbinary::game::displayable::canvas::StartCanvas', org::allbinary::game::displayable::canvas::StartCanvas);


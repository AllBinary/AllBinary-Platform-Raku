# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::midlet::ProgressMidlet;
need javax::microedition::lcdui::CommandListener;
my $jci_GameMidlet;

class org::allbinary::game::midlet::GameMidlet is org::allbinary::midlet::ProgressMidlet does javax::microedition::lcdui::CommandListener {
    has $.jf_enumerationUtil is rw = Any;
    has $.jf_basicColorFactory is rw = Any;
    has $.jf_features is rw = Any;
    has $.jf_midletStrings is rw = Any;
    has $.jf_myCommandsFactory is rw = Any;
    has $.jf_gameStrings is rw = Any;
    has $.jf_gameAdStateFactory is rw = Any;
    has $.jf_gameStateFactory is rw = Any;
    has $.jf_tsUtil is rw = Any;
    has $.jf_DISPLAYABLE is rw = Any;
    has $.jf_COMMAND_NAME is rw = Any;
    has $.jf_NO_COMMAND is rw = Any;
    has $.jf_NO_DISPLAYABLE is rw = Any;
    has $.jf_COMMAND_ACTION is rw = Any;
    has $.jf_PAUSE_APP_BACKGROUND is rw = Any;
    has $.jf_UN_PAUSE_APP_BACKGROUND is rw = Any;
    has $.jf_aboutCommandProcessor is rw = Any;
    has $.jf_webCommandProcessor is rw = Any;
    has $.jf_gameMidletStateFactory is rw = Any;
    has $.jf_gameStartTimeHelper is rw = Any;
    has $.jf_fullScreenUtil is rw = Any;
    has $.jf_debugInterface is rw = Any;
    has $.jf_allbinaryGameCanvasRunnableInterface is rw = Any;
    has $.jf_thread is rw = Any;
    has $.jf_loadGameForm is rw = Any;
    has $.jf_isFullScreen is rw = False;
    has $.jf_resized is rw = False;
    has $.jf_startedBefore is rw = False;

    submethod TWEAK() { $jci_GameMidlet or org::allbinary::game::midlet::GameMidlet.jclinit; }

    method jclinit() {
        return if $jci_GameMidlet;
        $jci_GameMidlet = True;
        org::allbinary::midlet::ProgressMidlet.jclinit;
    }

    method initFields_GameMidlet() {
        $!jf_enumerationUtil = JR.c('org::allbinary::util::EnumerationUtil').getInstance_0();
        $!jf_basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        $!jf_features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        $!jf_midletStrings = JR.c('org::allbinary::midlet::MidletStrings').getInstance_0();
        $!jf_myCommandsFactory = JR.c('org::allbinary::graphics::displayable::command::MyCommandsFactory').getInstance_0();
        $!jf_gameStrings = JR.c('org::allbinary::game::GameStrings').getInstance_0();
        $!jf_gameAdStateFactory = JR.c('org::allbinary::business::advertisement::GameAdStateFactory').getInstance_0();
        $!jf_gameStateFactory = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_DISPLAYABLE = ' Displayable: ';
        $!jf_COMMAND_NAME = 'command Name/Label: ';
        $!jf_NO_COMMAND = 'No Command';
        $!jf_NO_DISPLAYABLE = 'No Displayable';
        $!jf_COMMAND_ACTION = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('GameMidlet::').append_1($!jf_midletStrings.jf_COMMAND_ACTION).toString_0();
        $!jf_PAUSE_APP_BACKGROUND = 'pauseAppBackground';
        $!jf_UN_PAUSE_APP_BACKGROUND = 'unPauseAppBackground';
        $!jf_aboutCommandProcessor = JR.c('org::allbinary::graphics::displayable::screen::AboutCommandProcessor').getInstance_0();
        $!jf_webCommandProcessor = JR.c('org::allbinary::graphics::displayable::screen::WebCommandProcessor').getInstance_0();
        $!jf_gameMidletStateFactory = JR.c('org::allbinary::game::midlet::GameMidletStateFactory').getInstance_0();
        $!jf_gameStartTimeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(240);
        $!jf_fullScreenUtil = JR.c('org::allbinary::canvas::FullScreenUtil').getInstance_0();
        $!jf_allbinaryGameCanvasRunnableInterface = JR.c('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable').jsget_NULL_GAME_CANVAS_RUNNABLE;
        $!jf_thread = JR.c('org::allbinary::thread::NullThread').jsget_NULL_THREAD;
        $!jf_startedBefore = False;
        self;
    }
    method jinit_GameMidlet_1($clientInformationFactory is copy) {
        self.jinit_ProgressMidlet_1($clientInformationFactory);
        self.initFields_GameMidlet();
        JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().initWithRange_2(JR.i32(0x291), 6);
        $!jf_loadGameForm = JR.c('org::allbinary::graphics::displayable::screen::CommandForm').getNullCommandForm_0();
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        $progressCanvas.init_1(self);
        JR.c('org::allbinary::game::configuration::event::GameFeatureEventHandler').getInstance_0().addListenerInterface_1(JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0());
        JR.c('org::allbinary::game::configuration::persistance::GamePersistanceSingleton').getInstance_0().clear_0();
        $!jf_debugInterface = JR.c('org::allbinary::debug::DebugFactory').getInstance_0();
        self.init_0();
        self;
    }
    method init_0() {
    }
    method setDemo_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method createGame_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method mediaShutdown_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method stopAll_0() {
    }
    method pauseApp_0() {
        self.pauseAppBackground_1(True);
        my $gameAdState = $!jf_gameAdStateFactory.getCurrentInstance_0();
        $gameAdState.getAdvertisements_0().stopAll_0();
    }
    method pauseAppBackground_1($background is copy) {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, $!jf_PAUSE_APP_BACKGROUND);
        if ((!JR.same($!jf_allbinaryGameCanvasRunnableInterface, JR.c('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable').jsget_NULL_GAME_CANVAS_RUNNABLE))) {
            $!jf_allbinaryGameCanvasRunnableInterface.pause_0();
        } else {
            self.jf_logUtil.putF_3('<<<<<< Null', self, $!jf_PAUSE_APP_BACKGROUND);
        }
        JR.c('org::allbinary::input::AllBinarySensorManager').getInstance_0().shutdown_0();
    }
    method unPauseApp_0() {
        self.unPauseAppBackground_1(True);
        my $gameAdState = $!jf_gameAdStateFactory.getCurrentInstance_0();
        $gameAdState.getAdvertisements_0().startAll_0();
    }
    method unPauseAppBackground_1($background is copy) {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, $!jf_UN_PAUSE_APP_BACKGROUND);
        JR.c('org::allbinary::input::AllBinarySensorManager').getInstance_0().init_0();
        my $gameCanvasRunnableInterface = $!jf_allbinaryGameCanvasRunnableInterface;
        if ((!JR.same($gameCanvasRunnableInterface, JR.c('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable').jsget_NULL_GAME_CANVAS_RUNNABLE))) {
            $gameCanvasRunnableInterface.unPause_0();
        } else {
            self.jf_logUtil.putF_3('<<<<<< Null', self, $!jf_UN_PAUSE_APP_BACKGROUND);
        }
    }
    method destroyAppInRunnable_2($unconditional is copy, $isProgress is copy) {
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        if ($isProgress) {
            $progressCanvas.start_0();
            self.commandAction_2($!jf_myCommandsFactory.jf_SET_DISPLAYABLE, $progressCanvas);
        }
        self.destroyApp_1($unconditional);
        if ($isProgress) {
            $progressCanvas.end_0();
        }
    }
    method destroyApp_1($unconditional is copy) {
        my $METHOD_NAME = 'GameMidlet::destroyApp';
        {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::canvas::GameStatisticsFactory').getInstance_0().toString_0(), self, $METHOD_NAME);
            my $gameAdState = $!jf_gameAdStateFactory.getCurrentInstance_0();
            $gameAdState.getAdvertisements_0().stopAll_0();
            if ((!self.isDestroyed_0())) {
                self.stopGameCanvasRunnableInterface_0();
                self.setGameCanvasRunnableInterface_1(JR.c('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable').jsget_NULL_GAME_CANVAS_RUNNABLE);
                self.mediaShutdown_0();
            } else {
                self.jf_logUtil.putF_3('Midlet Managment Error: Midlet Should Only Be Destroyed Once', self, $METHOD_NAME);
            }
            self.org::allbinary::midlet::ProgressMidlet::destroyApp_1(True);
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(self.jf_commonStrings.jf_END, self, $METHOD_NAME);
            CATCH { default {
                my $jcaughtN103433 = JR.caught($_);
                if (JR.instanceOf($jcaughtN103433, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN103433;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, $METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN103433);
                }
            } }
        }
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_END, self, $METHOD_NAME);
    }
    method startApp_0() {
        {
            my $gameAdState = $!jf_gameAdStateFactory.getCurrentInstance_0();
            $gameAdState.getAdvertisements_0().startAll_0();
            my $START_APP = 'startApp';
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, $START_APP);
            my $gameCanvasRunnableInterface = $!jf_allbinaryGameCanvasRunnableInterface;
            if ((JR.same($gameCanvasRunnableInterface, JR.c('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable').jsget_NULL_GAME_CANVAS_RUNNABLE))) {
                $!jf_gameMidletStateFactory.setCurrentGameState_1($!jf_gameStateFactory.jf_NO_GAME_STATE);
                self.setDemo_0();
            } else {
                self.jf_logUtil.putF_3('GameCanvasRunnableInterface is available', self, $START_APP);
                if ((JR.same($gameCanvasRunnableInterface, self.getCurrentDisplayable_0()))) {
                    self.unPauseAppBackground_1(False);
                } else {
                    self.jf_logUtil.putF_3('GameCanvasRunnableInterface is not current displayable', self, $START_APP);
                }
            }
            CATCH { default {
                my $jcaughtN104012 = JR.caught($_);
                if (JR.instanceOf($jcaughtN104012, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN104012;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'startApp', $e);
            self.destroyApp_1(False);
            self.notifyDestroyed_0();
                } else {
                    JR.throw($jcaughtN104012);
                }
            } }
        }
    }
    method commandAction_2($command is copy, $displayable is copy) {
        {
            my $displayableAsString = $!jf_NO_DISPLAYABLE;
            if ((($displayable).defined)) {
                $displayableAsString = $displayable.toString_0();
            }
            my $label = $!jf_NO_COMMAND;
            if ((($command).defined)) {
                $label = $command.getLabel_0();
            }
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_COMMAND_NAME).append_1($label).append_1($!jf_DISPLAYABLE).append_1($displayableAsString).toString_0(), self, $!jf_COMMAND_ACTION);
            my $gameCommandsFactory = JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0();
            my $allbinaryGameCanvasRunnableInterface = $!jf_allbinaryGameCanvasRunnableInterface;
            my $gameCanvasRunnableInterface = $allbinaryGameCanvasRunnableInterface;
            if ((JR.same($command, $gameCommandsFactory.jf_SHOW_GAME_CANVAS))) {
                if (((!JR.same(self.getDisplay_0().getCurrent_0(), $gameCanvasRunnableInterface)) && (!JR.same($allbinaryGameCanvasRunnableInterface.getType_0(), JR.c('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable').jsget_NULL_GAME_CANVAS_RUNNABLE.getType_0())))) {
                    self.setDisplay_1($gameCanvasRunnableInterface);
                }
                self.unPauseAppBackground_1(False);
            } elsif ((JR.same($command, $gameCommandsFactory.jf_CLOSE_AND_SHOW_GAME_CANVAS))) {
                my $menuListener = $displayable;
                $menuListener.close_0();
                self.setDisplay_1($gameCanvasRunnableInterface);
                self.unPauseAppBackground_1(False);
            } elsif ((JR.same($command, $gameCommandsFactory.jf_EXIT_COMMAND))) {
                if ((JR.c('org::allbinary::game::midlet::GameMidletEventHandler').getInstance_0().getEventListenerInterfaceListP_0().size_0() == 0)) {
                    self.exitProgress_1(True);
                }
                JR.c('org::allbinary::game::midlet::GameMidletEventHandler').getInstance_0().fireEvent_1(JR.c('org::allbinary::game::midlet::DemoGameMidletEvent').new.jinit_DemoGameMidletEvent_2(self, JR.c('org::allbinary::game::midlet::DemoGameMidletStateFactory').getInstance_0().jf_NONE));
            } elsif ((JR.same($command, $gameCommandsFactory.jf_EXIT_WITHOUT_PROGRESS_COMMAND))) {
                self.exitProgress_1(False);
            } elsif ((((JR.same($command, $gameCommandsFactory.jf_START_COMMAND)) || (JR.same($command, $gameCommandsFactory.jf_RESTART_COMMAND))) || (JR.same($command, $gameCommandsFactory.jf_CONTINUE_COMMAND)))) {
                if (((!JR.same($!jf_gameMidletStateFactory.getCurrentGameState_0(), $!jf_gameStateFactory.jf_PLAYING_GAME_STATE)) || (JR.same($command, $gameCommandsFactory.jf_RESTART_COMMAND)))) {
                    if ($!jf_gameStartTimeHelper.isTimeTNT_0()) {
                        if (((JR.same($command, $gameCommandsFactory.jf_START_COMMAND)) && self.isDemoLoading_0())) {
                            self.jf_logUtil.putF_3('Trying to Start Game Before Loading Complete', self, $!jf_midletStrings.jf_COMMAND_ACTION);
                        } else {
                            $!jf_startedBefore = True;
                            self.createGame_0();
                            $!jf_gameMidletStateFactory.setCurrentGameState_1($!jf_gameStateFactory.jf_PLAYING_GAME_STATE);
                        }
                    } else {
                        self.jf_logUtil.putF_3('Starting Game Too Often', self, $!jf_midletStrings.jf_COMMAND_ACTION);
                    }
                } else {
                    self.jf_logUtil.putF_3('Already in playing state', self, $!jf_COMMAND_ACTION);
                }
            } elsif ((JR.same($command, $gameCommandsFactory.jf_BUY_COMMAND))) {
                my $inApplicationPurchaseFactory = JR.c('org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory').getInstance_0();
                my $list = JR.c('org::allbinary::logic::system::security::licensing::LockableFeatureFactory').getInstance_0().getList_0();
                my $lockableFeature = $list.get_1(0);
                if ((($list.size_0() > 0) && (!$inApplicationPurchaseFactory.isPurchased_1($lockableFeature)))) {
                    $inApplicationPurchaseFactory.purchase_1($lockableFeature);
                } else {
                    JR.c('org::allbinary::game::input::TextNotificationUtil').getInstance_0().fireSuccess_1('Already Purchased');
                }
            } elsif ((JR.same($command, $gameCommandsFactory.jf_QUIT_COMMAND))) {
                if ($!jf_gameStartTimeHelper.isTimeTNT_0()) {
                    if (JR.instanceOf($displayable, JR.c('org::allbinary::game::score::displayable::HighScoreTextBox'))) {
                        my $menuListener = $displayable;
                        $menuListener.close_0();
                    }
                    self.stopGameCanvasRunnableInterface_0();
                    $!jf_gameMidletStateFactory.setCurrentGameState_1($!jf_gameStateFactory.jf_NO_GAME_STATE);
                    self.setDemo_0();
                }
            } elsif ((JR.same($command, $!jf_myCommandsFactory.jf_RESUME_COMMAND))) {
                self.unPauseAppBackground_1(False);
            } elsif ((JR.same($command, $!jf_myCommandsFactory.jf_PAUSE_COMMAND))) {
                self.pauseAppBackground_1(False);
            } elsif ((JR.same($command, $!jf_myCommandsFactory.jf_SET_DISPLAYABLE))) {
                self.pauseAppBackground_1(False);
                self.setDisplay_1($displayable);
            } elsif ((JR.same($command, $gameCommandsFactory.jf_SET_MENU_DISPLAYABLE))) {
                self.pauseAppBackground_1(False);
                my $menuListener = $displayable;
                $menuListener.open_0();
                self.setDisplay_1($displayable);
            } elsif ((JR.same($command, $gameCommandsFactory.jf_START_TRACE))) {
                $!jf_debugInterface.start_0();
                my $gameCanvas = $allbinaryGameCanvasRunnableInterface;
                $gameCanvas.addCommand_1($gameCommandsFactory.jf_STOP_TRACE);
                $gameCanvas.removeCommand_1($gameCommandsFactory.jf_START_TRACE);
            } elsif ((JR.same($command, $gameCommandsFactory.jf_STOP_TRACE))) {
                self.pauseAppBackground_1(False);
                $!jf_debugInterface.stop_0();
                self.unPauseAppBackground_1(False);
                my $gameCanvas = $allbinaryGameCanvasRunnableInterface;
                $gameCanvas.addCommand_1($gameCommandsFactory.jf_START_TRACE);
                $gameCanvas.removeCommand_1($gameCommandsFactory.jf_STOP_TRACE);
            } elsif ((JR.same($command, $gameCommandsFactory.jf_DEFAULT_OPTIONS))) {
                my $tempDisplayable = $displayable;
                if (JR.instanceOf($tempDisplayable, JR.c('org::allbinary::game::configuration::GameOptionsForm'))) {
                    JR.c('org::allbinary::game::configuration::feature::GameFeatureFormUtil').getInstance_0().setDefault_1($tempDisplayable);
                }
            } elsif ((JR.same($command, JR.c('org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas').jsget_DISPLAY))) {
                my $tempDisplayable = $displayable;
                if (JR.instanceOf($tempDisplayable, JR.c('org::allbinary::game::displayable::canvas::GameInputMappingCanvas'))) {
                    my $gameInputMappingCanvas = $tempDisplayable;
                    $gameInputMappingCanvas.update_0();
                }
                self.commandAction_2($gameCommandsFactory.jf_SET_MENU_DISPLAYABLE, self.getInputMappingInstructionsCanvas_0());
            } elsif (JR.c('org::allbinary::game::score::HighScoreCommandsFactory').getInstance_0().isHighScoreCommand_1($command)) {
                my $tempDisplayable = $displayable;
                if (JR.instanceOf($tempDisplayable, JR.c('org::allbinary::game::score::displayable::HighScoresCanvas'))) {
                    my $highScoresCanvas = $tempDisplayable;
                    $highScoresCanvas.updateCommand_1($command);
                }
            } elsif ((JR.same($command, JR.c('org::allbinary::game::score::HighScoreCommands').getInstance_0().jf_DISPLAY))) {
                self.commandAction_2($gameCommandsFactory.jf_SET_MENU_DISPLAYABLE, self.createHighScoresCanvas_0());
            } elsif ((JR.same($command, JR.c('org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas').jsget_CLOSE))) {
                my $menuListener = $displayable;
                $menuListener.close_0();
                self.commandAction_2(JR.c('org::allbinary::game::displayable::canvas::GameInputMappingCanvas').jsget_DISPLAY, JR.c('javax::microedition::lcdui::NullCanvas').jsget_NULL_CANVAS);
            } elsif ((JR.same($command, JR.c('org::allbinary::game::displayable::canvas::GameInputMappingCanvas').jsget_DISPLAY))) {
                if (JR.c('org::allbinary::J2MEUtil').isHTML_0()) {
                    self.pauseAppBackground_1(False);
                }
                self.commandAction_2($gameCommandsFactory.jf_SET_MENU_DISPLAYABLE, self.getInputMappingCanvas_0());
            } elsif ((JR.same($command, JR.c('org::allbinary::game::displayable::canvas::GameInputMappingCanvas').jsget_DEFAULT))) {
                my $tempDisplayable = $displayable;
                if (JR.instanceOf($tempDisplayable, JR.c('org::allbinary::game::displayable::canvas::GameInputMappingCanvas'))) {
                    my $gameInputMappingCanvas = $tempDisplayable;
                    $gameInputMappingCanvas.setDefault_0();
                }
            } elsif ((JR.same($command, JR.c('org::allbinary::game::configuration::InGameOptionsForm').jsget_DISPLAY))) {
                self.pauseAppBackground_1(False);
                my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
                $progressCanvas.addNormalPortion_2(50, 'In Game Options');
                my $layerManager = self.createGameLayerManager_0();
                my $inGameOptionsFormFactory = JR.c('org::allbinary::game::configuration::InGameOptionsFormFactory').getInstance_0();
                $inGameOptionsFormFactory.init_5(self, JR.c('org::allbinary::game::configuration::InGameFeatures').new.jinit_InGameFeatures_0(), 'Options In Game', $layerManager.getBackgroundBasicColor_0(), $layerManager.getForegroundBasicColor_0());
                my $inGameOptionsForm = $inGameOptionsFormFactory.get_0();
                $inGameOptionsForm.setItemStateListener_1($allbinaryGameCanvasRunnableInterface);
                self.commandAction_2($gameCommandsFactory.jf_SET_MENU_DISPLAYABLE, $inGameOptionsForm);
            } elsif ((JR.same($command, JR.c('org::allbinary::game::configuration::InGameOptionsForm').jsget_DEFAULT))) {
                my $inGameOptionsForm = JR.c('org::allbinary::game::configuration::InGameOptionsFormFactory').getInstance_0().get_0();
                JR.c('org::allbinary::game::configuration::feature::GameFeatureFormUtil').getInstance_0().setDefault_1($inGameOptionsForm);
            } elsif ((JR.same($command, $gameCommandsFactory.jf_DISPLAY_OPTIONS))) {
                JR.c('org::allbinary::media::audio::AllBinaryMediaManager').setMuted_1(True);
                self.stopAll_0();
                my $mainFeatureFactory = JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0();
                $!jf_isFullScreen = $!jf_features.isFeature_1($mainFeatureFactory.jf_FULL_SCREEN);
                JR.c('org::allbinary::graphics::ResizableListenerHandler').getInstance_0().fireEvent_1(True);
                self.setResized_1(False);
                self.commandAction_2($gameCommandsFactory.jf_SET_MENU_DISPLAYABLE, self.getGameOptionsForm_0());
            } elsif ((JR.same($command, $gameCommandsFactory.jf_CLOSE_OPTIONS))) {
                JR.c('org::allbinary::graphics::ResizableListenerHandler').getInstance_0().fireEvent_1(False);
                self.commandAction_2($gameCommandsFactory.jf_CLOSE_AND_SHOW_GAME_CANVAS, $displayable);
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Close isFullScreen/change: ');
                $stringBuffer.appendboolean_1($!jf_isFullScreen);
                $stringBuffer.appendboolean_1($!jf_fullScreenUtil.isScreenChange_1($!jf_isFullScreen));
                $stringBuffer.append_1(' isResized: ');
                $stringBuffer.appendboolean_1(self.isResized_0());
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringBuffer.toString_0(), self, $!jf_COMMAND_ACTION);
                if ((self.isResized_0() || $!jf_fullScreenUtil.isScreenChange_1($!jf_isFullScreen))) {
                    self.updateFullScreen_0();
                }
                JR.c('org::allbinary::media::audio::AllBinaryMediaManager').setMuted_1(False);
            } elsif ((JR.same($command, $gameCommandsFactory.jf_DISPLAY_LOAD_FORM))) {
                self.pauseAppBackground_1(False);
                my $keyValuePersistance = JR.c('org::allbinary::game::configuration::persistance::GamePersistanceSingleton').getInstance_0();
                $keyValuePersistance.clear_0();
                $keyValuePersistance.loadAll_1(self.jf_abeClientInformation);
                if ((JR.same(self.getLoadGameForm_0(), JR.c('org::allbinary::graphics::displayable::screen::CommandForm').getNullCommandForm_0()))) {
                    my $layerManager = self.createGameLayerManager_0();
                    self.setLoadGameForm_1(JR.c('org::allbinary::game::configuration::LoadGameForm').new.jinit_LoadGameForm_4(self, 'Load Game', $layerManager.getBackgroundBasicColor_0(), $layerManager.getForegroundBasicColor_0()));
                } else {
                    self.getLoadGameForm_0().update_0();
                }
                self.commandAction_2($gameCommandsFactory.jf_SET_MENU_DISPLAYABLE, self.getLoadGameForm_0());
            } elsif ((JR.same($command, $gameCommandsFactory.jf_LOAD_FILE))) {
                my $loadGameForm = self.getLoadGameForm_0();
                my $index = $loadGameForm.getSelectedId_0();
                if (($index != JR.i32(-1))) {
                    my $keyValuePersistance = JR.c('org::allbinary::game::configuration::persistance::GamePersistanceSingleton').getInstance_0();
                    self.setStartStateHashtable_1($keyValuePersistance.get_1($index));
                    my $menuListener = self.getLoadGameForm_0();
                    $menuListener.close_0();
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').getInstance_0().toString_0(), self, $!jf_COMMAND_ACTION);
                    self.commandAction_2($gameCommandsFactory.jf_START_COMMAND, JR.c('javax::microedition::lcdui::NullCanvas').jsget_NULL_CANVAS);
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler').getInstance_0().toString_0(), self, $!jf_COMMAND_ACTION);
                }
            } elsif ((JR.same($command, $gameCommandsFactory.jf_DELETE_FILE))) {
                my $loadGameForm = self.getLoadGameForm_0();
                my $index = $loadGameForm.getSelectedText_0();
                if (($index != JR.i32(-1))) {
                    my $keyValuePersistance = JR.c('org::allbinary::game::configuration::persistance::GamePersistanceSingleton').getInstance_0();
                    $keyValuePersistance.delete_2(self.jf_abeClientInformation, $index);
                    $keyValuePersistance.clear_0();
                    $keyValuePersistance.loadAllSize_2(self.jf_abeClientInformation, 1);
                    self.getLoadGameForm_0().update_0();
                }
            } elsif ((JR.same($command, $gameCommandsFactory.jf_SAVE))) {
                my $keyValuePersistance = JR.c('org::allbinary::game::configuration::persistance::GamePersistanceSingleton').getInstance_0();
                self.pauseAppBackground_1(False);
                $keyValuePersistance.save_2(self.jf_abeClientInformation, self.getCurrentStateHashtable_0());
                self.unPauseAppBackground_1(False);
            } elsif ((JR.same($command, JR.c('org::allbinary::game::score::displayable::HighScoreUtil').jsget_SUBMIT_TEXTBOX_COMMAND))) {
                self.jf_logUtil.putF_3('Submitted Score', self, $!jf_COMMAND_ACTION);
                if (JR.instanceOf($displayable, JR.c('org::allbinary::game::score::displayable::HighScoreTextBox'))) {
                    my $highScoreTextBox = $displayable;
                    $highScoreTextBox.jf_submitted = True;
                }
                $allbinaryGameCanvasRunnableInterface.setHighScoreSubmitted_1(True);
                self.commandAction_2($gameCommandsFactory.jf_CLOSE_AND_SHOW_GAME_CANVAS, $displayable);
            } elsif ((JR.same($command, $gameCommandsFactory.jf_DISPLAY_ABOUT))) {
                $!jf_aboutCommandProcessor.process_3(self, $gameCommandsFactory.jf_SET_MENU_DISPLAYABLE, self.getAboutCanvas_0());
            } elsif ((JR.same($command, $gameCommandsFactory.jf_OPEN_WEB_URL))) {
                $!jf_webCommandProcessor.process_3(self, $gameCommandsFactory.jf_OPEN_WEB_URL, JR.c('javax::microedition::lcdui::NullCanvas').jsget_NULL_CANVAS);
            } elsif ((JR.same($command, $gameCommandsFactory.jf_TOGGLE_KEYBOARD))) {
                my $virtualKeyboardEventHandler = JR.c('org::allbinary::input::event::VirtualKeyboardEventHandler').getInstance_0();
                $virtualKeyboardEventHandler.fireEvent_1($virtualKeyboardEventHandler.jf_SHOW_EVENT);
            } elsif (($!jf_tsUtil.compareTo_2($command.getLabel_0(), $gameCommandsFactory.jf_TOGGLE_FULLSCREEN.getLabel_0()) == 0)) {
                my $mainFeatureFactory = JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0();
                my $isFullScreen = $!jf_features.isFeature_1($mainFeatureFactory.jf_FULL_SCREEN);
                if ($isFullScreen) {
                    $!jf_features.removeDefault_1($mainFeatureFactory.jf_FULL_SCREEN);
                } else {
                    $!jf_features.addDefault_1($mainFeatureFactory.jf_FULL_SCREEN);
                }
                self.updateFullScreen_0();
            }
            CATCH { default {
                my $jcaughtN104687 = JR.caught($_);
                if (JR.instanceOf($jcaughtN104687, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN104687;
            self.jf_logUtil.put_4(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonStrings.jf_EXCEPTION_LABEL).append_1($command.getLabel_0()).toString_0(), self, $!jf_midletStrings.jf_COMMAND_ACTION, $e);
            if ((!JR.same($command, JR.c('org::allbinary::game::commands::GameCommandsFactory').getInstance_0().jf_EXIT_COMMAND))) {
                self.exitProgress_1(False);
            }
                } else {
                    JR.throw($jcaughtN104687);
                }
            } }
        }
    }
    method updateFullScreen_0() {
        my $mainFeatureFactory = JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0();
        my $isFullScreen = $!jf_features.isFeature_1($mainFeatureFactory.jf_FULL_SCREEN);
        my $displayable = self.getDisplay_0().getCurrent_0();
        if (JR.instanceOf($displayable, JR.c('javax::microedition::lcdui::Canvas'))) {
            my $canvas = $displayable;
            $canvas.setFullScreenMode_1($isFullScreen);
        }
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method getInputMappingInstructionsCanvas_0() {
        return JR.c('org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas').new.jinit_GameInputMappingInstructionsCanvas_2(self, self.createGameLayerManager_0());
    }
    method getInputMappingCanvas_0() {
        return JR.c('org::allbinary::game::displayable::canvas::GameInputMappingCanvas').new.jinit_GameInputMappingCanvas_4(self.jf_abeClientInformation, self, self.createGameLayerManager_0(), self.getHelpPaintable_0());
    }
    method getAboutCanvas_0() {
        return JR.c('org::allbinary::game::displayable::canvas::BasicPaintablesCanvas').new.jinit_BasicPaintablesCanvas_4(self, JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf_ABOUT, self.createGameLayerManager_0(), JR.c('org::allbinary::graphics::displayable::screen::AboutPaintableFactory').getInstance_0().jf_paintableArray);
    }
    method getHelpPaintable_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method createHighScoresCanvas_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method startGameCanvasRunnableInterface_0() {
        my $threadFactoryUtil = JR.c('org::allbinary::thread::ThreadFactoryUtil').getInstance_0();
        $!jf_thread = $threadFactoryUtil.getInstanceGameCanvasRunnable_1($!jf_allbinaryGameCanvasRunnableInterface);
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Thread Priority: ').appendint_1($!jf_thread.getPriority_0()).toString_0(), self, 'startGameCanvasRunnableInterface');
        $!jf_allbinaryGameCanvasRunnableInterface.setThread_1($!jf_thread);
        $threadFactoryUtil.start_1($!jf_thread);
    }
    method stopGameCanvasRunnableInterface_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, $!jf_gameStrings.jf_STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
        JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().removeAllListeners_0();
        JR.c('org::allbinary::graphics::color::ColorChangeEventHandler').getInstance_0().removeAllListeners_0();
        JR.c('org::allbinary::game::displayable::canvas::GameEventHandlerUtil').removeAllListeners_0();
        my $gameCanvasRunnableInterface = $!jf_allbinaryGameCanvasRunnableInterface;
        if ((!JR.same($gameCanvasRunnableInterface, JR.c('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable').jsget_NULL_GAME_CANVAS_RUNNABLE))) {
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Set Running False: ').append_1($gameCanvasRunnableInterface.toString_0()).toString_0(), self, $!jf_gameStrings.jf_STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
            $gameCanvasRunnableInterface.setRunning_1(False);
        } else {
            self.jf_logUtil.putF_3('StopGame - Could Not Stop', self, $!jf_gameStrings.jf_STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
        }
        JR.c('org::allbinary::thread::ThreadUtil').getInstance_0().join_1($!jf_thread);
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        if ($!jf_features.isFeature_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_LOAD_ALL)) {
            $progressCanvas.addNormalPortion_2(50, 'Stopped Game Runnable');
        } else {
            $progressCanvas.addNormalPortion_2(50, 'Stopped Main Runnable');
        }
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_END, self, $!jf_gameStrings.jf_STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
    }
    method getGameCanvasRunnableInterface_0() {
        return $!jf_allbinaryGameCanvasRunnableInterface;
    }
    method setGameCanvasRunnableInterface_1($gameCanvasRunnableInterface is copy) {
        $!jf_allbinaryGameCanvasRunnableInterface = $gameCanvasRunnableInterface;
    }
    method createGameLayerManager_0() {
        my $gameInfo = JR.c('org::allbinary::game::GameInfo').new.jinit_GameInfo_5(JR.c('org::allbinary::game::GameTypeFactory').getInstance_0().jf_SINGLE_PLAYER, JR.c('org::allbinary::game::GameMode').jsget_SERVER, JR.c('org::allbinary::game::PlayerTypesFactory').getInstance_0().jf_PLAYER_TYPE_ONE, 1, 1);
        return JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').new.jinit_AllBinaryGameLayerManager_3($!jf_basicColorFactory.jf_BLACK, $!jf_basicColorFactory.jf_WHITE, $gameInfo);
    }
    method getGameOptionsForm_0() {
        my $layerManager = self.createGameLayerManager_0();
        return JR.c('org::allbinary::game::configuration::GameOptionsFormFactory').getInstance_0().init_4(self, 'Game Options', $layerManager.getBackgroundBasicColor_0(), $layerManager.getForegroundBasicColor_0());
    }
    method save_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_SAVE);
        my $hashtable = self.getCurrentStateHashtable_0();
        JR.c('org::allbinary::game::configuration::persistance::GamePersistanceSingleton').getInstance_0().save_2(self.jf_abeClientInformation, $hashtable);
    }
    method getCurrentStateHashtable_0() {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'getCurrentStateHashtable');
        my $hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        if ((!JR.same($!jf_allbinaryGameCanvasRunnableInterface, JR.c('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable').jsget_NULL_GAME_CANVAS_RUNNABLE))) {
            my $currentHashtable = $!jf_allbinaryGameCanvasRunnableInterface.getCurrentStateHashtable_0();
            my $enumeration = $currentHashtable.keys_0();
            my $key = Any;
            while ($!jf_enumerationUtil.hasMoreElements_1($enumeration)) {
                $key = $!jf_enumerationUtil.nextElement_1($enumeration);
                $hashtable.put_2($key, $currentHashtable.get_1($key));
            }
        }
        return $hashtable;
    }
    method setLoadGameForm_1($loadGameForm is copy) {
        $!jf_loadGameForm = $loadGameForm;
    }
    method getLoadGameForm_0() {
        return $!jf_loadGameForm;
    }
    method setResized_1($resized is copy) {
        $!jf_resized = $resized;
    }
    method isResized_0() {
        return $!jf_resized;
    }
    method isDemoLoading_0() {
        if ($!jf_startedBefore) {
            return False;
        }
        my $displayable = self.getDisplay_0().getCurrent_0();
        if (JR.instanceOf($displayable, JR.c('org::allbinary::game::displayable::canvas::DemoCanvas'))) {
            my $demoCanvas = $displayable;
            if ($demoCanvas.isDemoLoading_0()) {
                return True;
            }
        }
        return False;
    }
}


JR.register('org::allbinary::game::midlet::GameMidlet', org::allbinary::game::midlet::GameMidlet);


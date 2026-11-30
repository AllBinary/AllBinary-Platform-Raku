# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
need org::allbinary::game::input::GameInputProcessorInterface;
need org::allbinary::game::input::PlayerGameInputCompositeInterface;
need org::allbinary::thread::ABRunnable;
my $jci_MapSelectionGameInputProcessor;
my $jci_MapSelectionGameInputProcessor_MapSelectionRunnable;

class org::allbinary::game::input::MapSelectionGameInputProcessor is org::allbinary::canvas::Processor does org::allbinary::game::input::GameInputProcessorInterface does org::allbinary::game::input::PlayerGameInputCompositeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_gameCanvas is rw = Any;
    has $.jf_raceTrackGeographicMapInterfaceFactoryInterface is rw = Any;
    has $.jf_preGameSelectorPaintable is rw = Any;
    has $.jf_inputTimeHelper is rw = Any;
    has $.jf_playerGameInput is rw = Any;
    has $.jf_lockedIndex is rw = 0;
    has $.jf_abRunnable is rw = Any;

    submethod TWEAK() { $jci_MapSelectionGameInputProcessor or org::allbinary::game::input::MapSelectionGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_MapSelectionGameInputProcessor;
        $jci_MapSelectionGameInputProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_MapSelectionGameInputProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_inputTimeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(650);
        $!jf_abRunnable = JR.c('org::allbinary::game::input::MapSelectionGameInputProcessor_MapSelectionRunnable').new.jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_1(self);
        self;
    }
    method jinit_MapSelectionGameInputProcessor_4($gameCanvas is copy, $raceTrackGeographicMapInterfaceFactoryInterface is copy, $mapSelectorPaintable is copy, $lockedIndex is copy) {
        self.jinit_Processor_0();
        self.initFields_MapSelectionGameInputProcessor();
        $!jf_gameCanvas = $gameCanvas;
        $!jf_raceTrackGeographicMapInterfaceFactoryInterface = $raceTrackGeographicMapInterfaceFactoryInterface;
        $!jf_preGameSelectorPaintable = $mapSelectorPaintable;
        $!jf_playerGameInput = JR.c('org::allbinary::game::input::GameInputProcessorComposite').new.jinit_GameInputProcessorComposite_2('Map Selection', self);
        $!jf_lockedIndex = $lockedIndex;
        self;
    }
    method process_0() {
        self.getPlayerGameInput_0().update_0();
    }
    method onInput_1($list is copy) {
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $anyType = $list.get_1($index);
            my $key = JR.c('org::allbinary::game::input::event::GameKeyEventUtil').getKey_1($anyType);
            if (((((JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT)) || (JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT))) || (JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_UP))) || (JR.same($key, JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN)))) {
                if ($!jf_inputTimeHelper.isTimeTNT_0()) {
                    JR.c('org::allbinary::media::audio::SecondaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::media::audio::SelectSound').getInstance_0());
                    $!jf_preGameSelectorPaintable.getPreGameSelectionForm_0().processInputKey_1($key);
                    last;
                }
            } elsif (($key == JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0)) {
                my $selectedIndex = $!jf_preGameSelectorPaintable.getPreGameSelectionForm_0().getSelectedIndex_0();
                if ((($selectedIndex < $!jf_lockedIndex) || (!JR.c('org::allbinary::logic::system::security::licensing::LockedUtil').getInstance_0().isLocked_0()))) {
                    if ((!$!jf_abRunnable.isRunning_0())) {
                        $!jf_abRunnable.setRunning_1(True);
                        JR.c('org::allbinary::thread::ThreadObjectUtil').getInstance_0().processThread_1($!jf_abRunnable);
                    }
                    last;
                } else {
                    JR.c('org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil').getInstance_0().fire_0();
                }
            }
            $list.clear_0();
        }
        }
    }
    method processInput_1($layerManager is copy) {
    }
    method initInputProcessors_0() {
    }
    method getName_0() {
        return self.toString_0();
    }
    method getPlayerGameInput_0() {
        return $!jf_playerGameInput;
    }
}

class org::allbinary::game::input::MapSelectionGameInputProcessor_MapSelectionRunnable is org::allbinary::thread::ABRunnable {
    has $.jf_inputProcessor is rw = Any;

    submethod TWEAK() { $jci_MapSelectionGameInputProcessor_MapSelectionRunnable or org::allbinary::game::input::MapSelectionGameInputProcessor_MapSelectionRunnable.jclinit; }

    method jclinit() {
        return if $jci_MapSelectionGameInputProcessor_MapSelectionRunnable;
        $jci_MapSelectionGameInputProcessor_MapSelectionRunnable = True;
        org::allbinary::thread::ABRunnable.jclinit;
    }

    method initFields_MapSelectionGameInputProcessor_MapSelectionRunnable() {
        self;
    }
        method jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_1($inputProcessor is copy) {
            self.jinit_ABRunnable_0();
            self.initFields_MapSelectionGameInputProcessor_MapSelectionRunnable();
            $!jf_inputProcessor = $inputProcessor;
            self;
        }
        method run_0() {
            {
                self.setRunning_1(True);
                JR.c('org::allbinary::media::audio::SecondaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::media::audio::SelectSound').getInstance_0());
                my $track = JR.i32($!jf_inputProcessor.jf_preGameSelectorPaintable.getPreGameSelectionForm_0().getSelectedIndex_0() + 1);
                my $wave = $!jf_inputProcessor.jf_raceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack_1($track);
                $!jf_inputProcessor.jf_gameCanvas.getLayerManager_0().getGameInfo_0().setCurrentLevel_1($wave);
                $!jf_inputProcessor.jf_gameCanvas.buildGameInit_1(False);
                JR.c('org::allbinary::game::input::event::GameKeyEventHandler').getInstance_0().removeListener_1($!jf_inputProcessor.getPlayerGameInput_0());
                self.setRunning_1(False);
                CATCH { default {
                    my $jcaughtN84902 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN84902, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN84902;
                self.setRunning_1(False);
                my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                    } else {
                        JR.throw($jcaughtN84902);
                    }
                } }
            }
        }
}


JR.register('org::allbinary::game::input::MapSelectionGameInputProcessor', org::allbinary::game::input::MapSelectionGameInputProcessor);
JR.register('org::allbinary::game::input::MapSelectionGameInputProcessor_MapSelectionRunnable', org::allbinary::game::input::MapSelectionGameInputProcessor_MapSelectionRunnable);


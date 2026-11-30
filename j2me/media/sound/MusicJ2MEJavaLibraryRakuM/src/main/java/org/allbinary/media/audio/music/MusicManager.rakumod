# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::media::PlayerListener;
my $jci_MusicManager;
my $jci_MusicManager_MusicManagerPlayerListener;

class org::allbinary::media::audio::music::MusicManager is java::lang::Object {
    has $.jf_commonStrings is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_basicArrayListUtil is rw = Any;
    has $.jf_gameTickTimeDelayHelper is rw = Any;
    has $.jf_playerStateUtil is rw = Any;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_playerListener is rw = Any;
    has $.jf_PLAY is rw = Any;
    has $.jf_SONG is rw = Any;
    has $.jf_NEXT_SONG is rw = Any;
    has $.jf_STOPPING is rw = Any;
    has $.jf_ENDING is rw = Any;
    has $.jf_WAITING_FOR_MEDIA_TO_END is rw = Any;
    has $.jf_ALREADY_PLAYING is rw = Any;
    has $.jf_ALREADY_ENDED is rw = Any;
    has $.jf_songList is rw = Any;
    has $.jf_currentSongSound is rw = Any;
    has $.jf_nextSongSound is rw = Any;
    has $.jf_reset is rw = False;
    has $.jf_noDuration is rw = False;
    has $.jf_stopped is rw = False;

    submethod TWEAK() { $jci_MusicManager or org::allbinary::media::audio::music::MusicManager.jclinit; }

    method jclinit() {
        return if $jci_MusicManager;
        $jci_MusicManager = True;
    }

    method initFields_MusicManager() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        $!jf_playerStateUtil = JR.c('org::allbinary::media::audio::PlayerStateUtil').getInstance_0();
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        $!jf_playerListener = JR.c('org::allbinary::media::audio::music::MusicManager_MusicManagerPlayerListener').new.jinit_MusicManager_MusicManagerPlayerListener_1(self);
        $!jf_PLAY = 'Play ';
        $!jf_SONG = ' for: ';
        $!jf_NEXT_SONG = (JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_NEXT) ~ JR.s(' Song: '));
        $!jf_STOPPING = 'Stopping Current Song: ';
        $!jf_ENDING = 'Ending Current Song: ';
        $!jf_WAITING_FOR_MEDIA_TO_END = 'Waiting for media to end';
        $!jf_ALREADY_PLAYING = 'Already Playing: ';
        $!jf_ALREADY_ENDED = 'Last Song already ended: ';
        $!jf_currentSongSound = JR.c('org::allbinary::media::audio::NoSound').getInstance_0();
        $!jf_nextSongSound = JR.c('org::allbinary::media::audio::NoSound').getInstance_0();
        $!jf_stopped = True;
        self;
    }
    method jinit_MusicManager_2($musicServiceClass is copy, $songList is copy) {
        self.jinit_Object_0();
        self.initFields_MusicManager();
        $!jf_songList = $songList;
        self;
    }
    method startNewSong_0() {
        if ((JR.same($!jf_nextSongSound, JR.c('org::allbinary::media::audio::NoSound').getInstance_0()))) {
            my $randomSongSound = $!jf_basicArrayListUtil.getRandom_1($!jf_songList);
            self.nextSong_3($randomSongSound, 0, 0);
        }
        self.process_0();
    }
    method nextSong_3($nextSongSound is copy, $leftVolume is copy, $rightVolume is copy) {
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_NEXT_SONG).append_1($nextSongSound.getResource_0()).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
        $!jf_nextSongSound = $nextSongSound;
        self.reset_0();
        $!jf_stopped = False;
    }
    method reset_0() {
        $!jf_reset = True;
    }
    method process_0() {
        {
            if ($!jf_stopped) {
                return;
            }
            if (($!jf_songList.size_0() == 0)) {
                return;
            }
            if (((($!jf_timeDelayHelper.isTime_1($!jf_gameTickTimeDelayHelper.jf_startTime) && (!$!jf_noDuration))) || $!jf_reset)) {
                $!jf_reset = False;
                $!jf_noDuration = False;
                my $endingCurrentSongSound = $!jf_currentSongSound;
                my $nextSongSound = $!jf_nextSongSound;
                $!jf_nextSongSound = JR.c('org::allbinary::media::audio::NoSound').getInstance_0();
                if ((JR.same($nextSongSound, JR.c('org::allbinary::media::audio::NoSound').getInstance_0()))) {
                    $!jf_currentSongSound = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getRandom_1($!jf_songList);
                } else {
                    $!jf_currentSongSound = $nextSongSound;
                }
                my $startingCurrentSongSound = $!jf_currentSongSound;
                my $duration = JR.d2l($!jf_currentSongSound.getDuration_0());
                $!jf_timeDelayHelper.jf_delay = JR.i32($duration);
                if (($duration <= 0)) {
                    my $NO_DURATION_FOR = 'No Duration for: ';
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($NO_DURATION_FOR).append_1($!jf_currentSongSound.getResource_0()).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
                    $!jf_currentSongSound.getPlayerP_0().addPlayerListener_1($!jf_playerListener);
                    $!jf_noDuration = True;
                }
                if ((!JR.same($endingCurrentSongSound, JR.c('org::allbinary::media::audio::NoSound').getInstance_0()))) {
                    if (((JR.same($endingCurrentSongSound, $startingCurrentSongSound)) && (JR.same($endingCurrentSongSound.getPlayerP_0().getState_0(), JR.c('javax::microedition::media::Player_jstatics').jsget_STARTED)))) {
                        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_ALREADY_PLAYING).append_1($endingCurrentSongSound.getResource_0()).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
                        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_STOPPING).append_1($endingCurrentSongSound.getResource_0()).append_1($!jf_SONG).appendlong_1($duration).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
                        $endingCurrentSongSound.getPlayerP_0().stop_0();
                        self.waitForStateChange_2($endingCurrentSongSound, $startingCurrentSongSound);
                    } else {
                        if ((JR.same($endingCurrentSongSound.getPlayerP_0().getState_0(), JR.c('javax::microedition::media::Player_jstatics').jsget_STARTED))) {
                            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_STOPPING).append_1($endingCurrentSongSound.getResource_0()).append_1($!jf_SONG).appendlong_1($duration).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
                            $endingCurrentSongSound.getPlayerP_0().stop_0();
                            self.waitForStateChange_2($endingCurrentSongSound, $startingCurrentSongSound);
                        } else {
                            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_ALREADY_ENDED).append_1($!jf_PLAY).append_1($startingCurrentSongSound.getResource_0()).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
                            if (JR.c('org::allbinary::AvianUtil').isAvian_0()) {
                                $endingCurrentSongSound.getPlayerP_0().stop_0();
                                $startingCurrentSongSound.getPlayerP_0().stop_0();
                            }
                            $startingCurrentSongSound.getPlayerP_0().start_0();
                        }
                    }
                } else {
                    JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_PLAY).append_1($!jf_currentSongSound.getResource_0()).append_1($!jf_SONG).appendlong_1($duration).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
                    $!jf_currentSongSound.getPlayerP_0().start_0();
                }
            }
            CATCH { default {
                my $jcaughtN75614 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75614, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75614;
            my $resource = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            if ((!JR.same($!jf_currentSongSound, JR.c('org::allbinary::media::audio::NoSound').getInstance_0()))) {
                $resource = $!jf_currentSongSound.getResource_0();
            }
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4((JR.s($!jf_commonStrings.jf_EXCEPTION_LABEL) ~ JR.s($resource)), self, $!jf_commonStrings.jf_PROCESS, $e);
                } else {
                    JR.throw($jcaughtN75614);
                }
            } }
        }
    }
    method waitForStateChange_2($endingCurrentSongSound is copy, $startingCurrentSongSound is copy) {
        while ((JR.same($endingCurrentSongSound.getPlayerP_0().getState_0(), JR.c('javax::microedition::media::Player_jstatics').jsget_STARTED))) {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($!jf_WAITING_FOR_MEDIA_TO_END, self, $!jf_commonStrings.jf_PROCESS);
            JR.c('java::lang::Thread').sleep_1(100);
        }
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_playerStateUtil.convert_1($endingCurrentSongSound.getPlayerP_0().getState_0())).append_1($!jf_commonSeps.jf_SPACE).append_1($!jf_PLAY).append_1($startingCurrentSongSound.getResource_0()).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
        $startingCurrentSongSound.getPlayerP_0().start_0();
    }
    method stop_0() {
        {
            my $currentSongSound = $!jf_currentSongSound;
            if ((!JR.same($currentSongSound, JR.c('org::allbinary::media::audio::NoSound').getInstance_0()))) {
                $!jf_stopped = True;
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_ENDING).append_1($currentSongSound.getResource_0()).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
                $currentSongSound.getPlayerP_0().stop_0();
            }
            $!jf_timeDelayHelper.setStartTime_1(0);
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_commonStrings.jf_END).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($currentSongSound)).toString_0(), self, $!jf_commonStrings.jf_END);
            CATCH { default {
                my $jcaughtN78441 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78441, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78441;
            my $resource = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            if ((!JR.same($currentSongSound, JR.c('org::allbinary::media::audio::NoSound').getInstance_0()))) {
                $resource = $currentSongSound.getResource_0();
            }
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4((JR.s($!jf_commonStrings.jf_EXCEPTION_LABEL) ~ JR.s($resource)), self, $!jf_commonStrings.jf_END, $e);
                } else {
                    JR.throw($jcaughtN78441);
                }
            } }
        }
    }
}

class org::allbinary::media::audio::music::MusicManager_MusicManagerPlayerListener is java::lang::Object does javax::microedition::media::PlayerListener {
    has $.jf_musicManager is rw = Any;

    submethod TWEAK() { $jci_MusicManager_MusicManagerPlayerListener or org::allbinary::media::audio::music::MusicManager_MusicManagerPlayerListener.jclinit; }

    method jclinit() {
        return if $jci_MusicManager_MusicManagerPlayerListener;
        $jci_MusicManager_MusicManagerPlayerListener = True;
    }

    method initFields_MusicManager_MusicManagerPlayerListener() {
        self;
    }
        method jinit_MusicManager_MusicManagerPlayerListener_1($musicManager is copy) {
            self.jinit_Object_0();
            self.initFields_MusicManager_MusicManagerPlayerListener();
            $!jf_musicManager = $musicManager;
            self;
        }
        method playerUpdate_3($player is copy, $event is copy, $eventData is copy) {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($event, self, $!jf_musicManager.jf_commonStrings.jf_PROCESS);
            if ((((JR.same($event, JR.c('javax::microedition::media::PlayerListener_jstatics').jsget_END_OF_MEDIA)) || (JR.same($event, JR.c('javax::microedition::media::PlayerListener_jstatics').jsget_STOPPED))) || (JR.same($event, JR.c('javax::microedition::media::PlayerListener_jstatics').jsget_CLOSED)))) {
                $!jf_musicManager.reset_0();
            }
        }
}


JR.register('org::allbinary::media::audio::music::MusicManager', org::allbinary::media::audio::music::MusicManager);
JR.register('org::allbinary::media::audio::music::MusicManager_MusicManagerPlayerListener', org::allbinary::media::audio::music::MusicManager_MusicManagerPlayerListener);


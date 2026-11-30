# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
use v6.d;
need JR;
need java::lang::Object;
my $jci_MusicManager;

class org::allbinary::media::audio::music::MusicManager is java::lang::Object {
    has $.jf_PLAY is rw = Any;
    has $.jf_FOR is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_musicStrings is rw = Any;
    has $.jf_commonStateStrings is rw = Any;
    has $.jf_basicArrayListUtil is rw = Any;
    has $.jf_resourceUtil is rw = Any;
    has $.jf_androidServicesUtil is rw = Any;
    has $.jf_gameTickTimeDelayHelper is rw = Any;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_timeDelayHelper2 is rw = Any;
    has $.jf_songList is rw = Any;
    has $.jf_currentSongSound is rw = Any;
    has $.jf_nextSongSound is rw = Any;
    has $.jf_leftVolume is rw = 0;
    has $.jf_rightVolume is rw = 0;
    has $.jf_musicServiceClass is rw = Any;
    has $.jf_currentIntent is rw = Any;

    submethod TWEAK() { $jci_MusicManager or org::allbinary::media::audio::music::MusicManager.jclinit; }

    method jclinit() {
        return if $jci_MusicManager;
        $jci_MusicManager = True;
    }

    method initFields_MusicManager() {
        $!jf_PLAY = 'Play ';
        $!jf_FOR = ' for: ';
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_musicStrings = JR.c('org::allbinary::media::audio::music::MusicStrings').getInstance_0();
        $!jf_commonStateStrings = JR.c('org::allbinary::string::CommonStateStrings').getInstance_0();
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        $!jf_resourceUtil = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0();
        $!jf_androidServicesUtil = JR.c('org::allbinary::android::AndroidServicesUtil').getInstance_0();
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        $!jf_timeDelayHelper2 = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(1200);
        $!jf_currentSongSound = JR.c('org::allbinary::media::audio::NoSound').getInstance_0();
        $!jf_nextSongSound = JR.c('org::allbinary::media::audio::NoSound').getInstance_0();
        $!jf_leftVolume = 100;
        $!jf_rightVolume = 100;
        self;
    }
    method jinit_MusicManager_2($musicServiceClass is copy, $songList is copy) {
        self.jinit_Object_0();
        self.initFields_MusicManager();
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s($!jf_commonStateStrings.jf_CONTEXT) ~ JR.str($!jf_resourceUtil.getContext_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_musicServiceClass = $musicServiceClass;
        $!jf_currentIntent = JR.c('android::content::Intent').new.jinit_Intent_2($!jf_resourceUtil.getContext_0(), $musicServiceClass);
        $!jf_songList = $songList;
        self;
    }
    method nextSong_3($nextSongSound is copy, $leftVolume is copy, $rightVolume is copy) {
        if ((!($nextSongSound).defined)) {
            $nextSongSound = JR.c('org::allbinary::media::audio::NoSound').getInstance_0();
        }
        $!jf_nextSongSound = $nextSongSound;
        $!jf_leftVolume = $leftVolume;
        $!jf_rightVolume = $rightVolume;
        self.reset_0();
    }
    method reset_0() {
        $!jf_timeDelayHelper.jf_delay = 0;
    }
    method process_0() {
        if (($!jf_songList.size_0() == 0)) {
            return;
        }
        if ($!jf_timeDelayHelper.isTime_1($!jf_gameTickTimeDelayHelper.jf_startTime)) {
            self.startNewSong_0();
            return;
        }
        if ($!jf_timeDelayHelper2.isTime_1($!jf_gameTickTimeDelayHelper.jf_startTime)) {
            if ($!jf_androidServicesUtil.isServiceRunning_1($!jf_musicServiceClass.getName_0())) {
            } else {
                self.startNewSong_0();
            }
        }
    }
    method show_0() {
        {
            my $index = $!jf_songList.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            my $sound = $!jf_songList.get_1($index);
            my $duration = $sound.getDuration_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_PLAY).append_1($sound.getResource_0()).append_1($!jf_FOR).appendlong_1($duration).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
        }
        }
    }
    method startNewSong_0() {
        {
            $!jf_resourceUtil.getContext_0().stopService_1($!jf_currentIntent);
            if ((JR.same($!jf_nextSongSound, JR.c('org::allbinary::media::audio::NoSound').getInstance_0()))) {
                $!jf_currentSongSound = $!jf_basicArrayListUtil.getRandom_1($!jf_songList);
            } else {
                $!jf_currentSongSound = $!jf_nextSongSound;
                $!jf_nextSongSound = JR.c('org::allbinary::media::audio::NoSound').getInstance_0();
            }
            my $duration = JR.d2l($!jf_currentSongSound.getDuration_0());
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_PLAY).append_1($!jf_currentSongSound.getResource_0()).append_1($!jf_FOR).appendlong_1($duration).toString_0(), self, $!jf_commonStrings.jf_PROCESS);
            $!jf_timeDelayHelper.jf_delay = JR.i32($duration);
            $!jf_currentIntent.putExtra_2($!jf_musicStrings.jf_SONG_EXTRA, $!jf_resourceUtil.getResourceId_1($!jf_currentSongSound.getResource_0()).intValue_0());
            $!jf_currentIntent.putExtra_2($!jf_musicStrings.jf_LEFT_VOLUME, $!jf_leftVolume);
            $!jf_currentIntent.putExtra_2($!jf_musicStrings.jf_RIGHT_VOLUME, $!jf_rightVolume);
            $!jf_resourceUtil.getContext_0().startService_1($!jf_currentIntent);
            CATCH { default {
                my $jcaughtN71691 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71691, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71691;
            my $resource = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            if ((($!jf_currentSongSound).defined)) {
                $resource = $!jf_currentSongSound.getResource_0();
            }
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4((JR.s($!jf_commonStrings.jf_EXCEPTION_LABEL) ~ JR.s($resource)), self, $!jf_commonStrings.jf_PROCESS, $e);
                } else {
                    JR.throw($jcaughtN71691);
                }
            } }
        }
    }
    method stop_0() {
        $!jf_resourceUtil.getContext_0().stopService_1($!jf_currentIntent);
    }
    method pause_2($activity is copy, $musicServiceClass is copy) {
        $jci_MusicManager or org::allbinary::media::audio::music::MusicManager.jclinit;
        my $commonStateStrings = JR.c('org::allbinary::string::CommonStateStrings').getInstance_0();
        my $musicPauseIntent = JR.c('android::content::Intent').new.jinit_Intent_2($activity, $musicServiceClass);
        $musicPauseIntent.putExtra_2($commonStateStrings.jf_ON_START_COMMAND, 1);
        $activity.startService_1($musicPauseIntent);
    }
    method resume_2($activity is copy, $musicServiceClass is copy) {
        $jci_MusicManager or org::allbinary::media::audio::music::MusicManager.jclinit;
        if (JR.c('org::allbinary::android::AndroidServicesUtil').getInstance_0().isServiceRunning_1($musicServiceClass.getName_0())) {
            my $commonStateStrings = JR.c('org::allbinary::string::CommonStateStrings').getInstance_0();
            my $musicResumeIntent = JR.c('android::content::Intent').new.jinit_Intent_2($activity, $musicServiceClass);
            $musicResumeIntent.putExtra_2($commonStateStrings.jf_ON_START_COMMAND, 2);
            $activity.startService_1($musicResumeIntent);
        }
    }
}


JR.register('org::allbinary::media::audio::music::MusicManager', org::allbinary::media::audio::music::MusicManager);


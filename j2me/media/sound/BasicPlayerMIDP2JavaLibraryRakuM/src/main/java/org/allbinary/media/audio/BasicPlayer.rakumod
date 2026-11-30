# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::media::Player;
need org::allbinary::media::audio::TimeBaseInterface;
need org::allbinary::media::audio::Controllable2;
my $jci_BasicPlayer;
my $jsf_BasicPlayer__CONTROL_TYPE = 'ToneControl';

class org::allbinary::media::audio::BasicPlayer is java::lang::Object does javax::microedition::media::Player does org::allbinary::media::audio::TimeBaseInterface does org::allbinary::media::audio::Controllable2 {
    has $.jf_listenersList is rw = Any;
    has $.jf_timeBase is rw = Any;
    has $.jf_stateP is rw = 0;
    has $.jf_loopCountP is rw = 0;

    submethod TWEAK() { $jci_BasicPlayer or org::allbinary::media::audio::BasicPlayer.jclinit; }

    method jclinit() {
        return if $jci_BasicPlayer;
        $jci_BasicPlayer = True;
    }
    method jsget_CONTROL_TYPE() is rw { $jci_BasicPlayer or org::allbinary::media::audio::BasicPlayer.jclinit; $jsf_BasicPlayer__CONTROL_TYPE }

    method initFields_BasicPlayer() {
        $!jf_listenersList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_BasicPlayer_0() {
        self.jinit_Object_0();
        self.initFields_BasicPlayer();
        self.setLoopCount_1(0);
        self.setState_1(JR.c('javax::microedition::media::Player_jstatics').jsget_UNREALIZED);
        self;
    }
    method getContentType_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method getControl_1($controlType is copy) {
        return JR.c('org::allbinary::media::audio::NullControl').new.jinit_NullControl_0();
    }
    method getControls_0() {
        return JR.newArray(0, Any);
    }
    method close_0() {
    }
    method addPlayerListener_1($playerListener is copy) {
        if ((!$!jf_listenersList.contains_1($playerListener))) {
            $!jf_listenersList.add_1($playerListener);
        }
    }
    method removePlayerListener_1($playerListener is copy) {
        $!jf_listenersList.remove_1($playerListener);
    }
    method getState_0() {
        return $!jf_stateP;
    }
    method setState_1($state is copy) {
        $!jf_stateP = $state;
    }
    method getDuration_0() {
        return 0;
    }
    method getMediaTime_0() {
        return 0;
    }
    method getTimeBase_0() {
        return $!jf_timeBase;
    }
    method setTimeBase_1($timeBase is copy) {
        $!jf_timeBase = $timeBase;
    }
    method deallocate_0() {
    }
    method prefetch_0() {
    }
    method realize_0() {
    }
    method setLoopCount_1($count is copy) {
        $!jf_loopCountP = $count;
    }
    method getLoopCount_0() {
        return $!jf_loopCountP;
    }
    method setMediaTime_1($now is copy) {
        return 0;
    }
    method start_0() {
        self.setState_1(JR.c('javax::microedition::media::Player_jstatics').jsget_STARTED);
    }
    method stop_0() {
        self.setState_1(JR.c('javax::microedition::media::Player_jstatics').jsget_PREFETCHED);
    }
    method setVolume_2($leftVolume is copy, $rightVolume is copy) {
    }
}


JR.register('org::allbinary::media::audio::BasicPlayer', org::allbinary::media::audio::BasicPlayer);


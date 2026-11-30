# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::BasicPlayer;
my $jci_NoPlayer;
my $jsf_NoPlayer__NO_PLAYER = Any;

class org::allbinary::media::audio::NoPlayer is org::allbinary::media::audio::BasicPlayer {

    submethod TWEAK() { $jci_NoPlayer or org::allbinary::media::audio::NoPlayer.jclinit; }

    method jclinit() {
        return if $jci_NoPlayer;
        $jci_NoPlayer = True;
        org::allbinary::media::audio::BasicPlayer.jclinit;
        $jsf_NoPlayer__NO_PLAYER = JR.c('org::allbinary::media::audio::NoPlayer').new.jinit_NoPlayer_0();
    }
    method jsget_NO_PLAYER() is rw { $jci_NoPlayer or org::allbinary::media::audio::NoPlayer.jclinit; $jsf_NoPlayer__NO_PLAYER }

    method initFields_NoPlayer() {
        self;
    }
    method jinit_NoPlayer_0() {
        self.jinit_BasicPlayer_0();
        self.initFields_NoPlayer();
        self;
    }
    method close_0() {
    }
    method getContentType_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING;
    }
    method getControl_1($controlType is copy) {
        return JR.c('org::allbinary::media::audio::NullControl').new.jinit_NullControl_0();
    }
    method getControls_0() {
        return JR.newArray(0, Any);
    }
}


JR.register('org::allbinary::media::audio::NoPlayer', org::allbinary::media::audio::NoPlayer);


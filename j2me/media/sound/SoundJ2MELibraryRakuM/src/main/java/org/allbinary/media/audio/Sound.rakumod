# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::SoundInterface;
need java::lang::Runnable;
my $jci_Sound;

class org::allbinary::media::audio::Sound is java::lang::Object does org::allbinary::media::audio::SoundInterface does java::lang::Runnable {
    has $.jf_resource is rw = Any;
    has $.jf_player is rw = Any;

    submethod TWEAK() { $jci_Sound or org::allbinary::media::audio::Sound.jclinit; }

    method jclinit() {
        return if $jci_Sound;
        $jci_Sound = True;
    }

    method initFields_Sound() {
        $!jf_player = JR.c('org::allbinary::media::audio::NoPlayer').jsget_NO_PLAYER;
        self;
    }
    method jinit_Sound_1($resource is copy) {
        self.jinit_Object_0();
        self.initFields_Sound();
        $!jf_resource = $resource;
        self;
    }
    method getResource_0() {
        return $!jf_resource;
    }
    method getPlayerP_0() {
        return $!jf_player;
    }
    method setPlayerP_1($player is copy) {
        $!jf_player = $player;
    }
    method init_0() {
    }
    method getDuration_0() {
        return JR.i32(-1);
    }
    method run_0() {
        {
            $!jf_player.start_0();
            CATCH { default {
                my $jcaughtN70483 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70483, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70483;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN);
                } else {
                    JR.throw($jcaughtN70483);
                }
            } }
        }
    }
}


JR.register('org::allbinary::media::audio::Sound', org::allbinary::media::audio::Sound);


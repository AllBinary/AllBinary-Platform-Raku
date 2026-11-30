# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::media::Controllable;
need javax::microedition::media::Player;
my $jci_PlayerComposite;

class org::allbinary::media::audio::PlayerComposite is java::lang::Object does javax::microedition::media::Controllable does javax::microedition::media::Player {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_player is rw = Any;
    has $.jf_timeElapsedHelper is rw = Any;
    has $.jf_gameTickTimeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_PlayerComposite or org::allbinary::media::audio::PlayerComposite.jclinit; }

    method jclinit() {
        return if $jci_PlayerComposite;
        $jci_PlayerComposite = True;
    }

    method initFields_PlayerComposite() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_timeElapsedHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        self;
    }
    method jinit_PlayerComposite_2($player is copy, $repeatTime is copy) {
        self.jinit_Object_0();
        self.initFields_PlayerComposite();
        $!jf_player = $player;
        $!jf_timeElapsedHelper.jf_delay = $repeatTime;
        self;
    }
    method addPlayerListener_1($playerListener is copy) {
        $!jf_player.addPlayerListener_1($playerListener);
    }
    method removePlayerListener_1($playerListener is copy) {
        $!jf_player.removePlayerListener_1($playerListener);
    }
    method close_0() {
        $!jf_player.close_0();
    }
    method deallocate_0() {
        $!jf_player.deallocate_0();
    }
    method getContentType_0() {
        return $!jf_player.getContentType_0();
    }
    method getDuration_0() {
        return $!jf_player.getDuration_0();
    }
    method getMediaTime_0() {
        return $!jf_player.getMediaTime_0();
    }
    method getTimeBase_0() {
        return ($!jf_player).getTimeBase_0();
    }
    method setTimeBase_1($timeBase is copy) {
        ($!jf_player).setTimeBase_1($timeBase);
    }
    method prefetch_0() {
        {
            $!jf_player.prefetch_0();
            CATCH { default {
                my $jcaughtN80612 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80612, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80612;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'prefetch', $e);
                } else {
                    JR.throw($jcaughtN80612);
                }
            } }
        }
    }
    method realize_0() {
        {
            $!jf_player.realize_0();
            CATCH { default {
                my $jcaughtN80762 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80762, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80762;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'realize', $e);
                } else {
                    JR.throw($jcaughtN80762);
                }
            } }
        }
    }
    method getState_0() {
        return $!jf_player.getState_0();
    }
    method setLoopCount_1($count is copy) {
        $!jf_player.setLoopCount_1($count);
    }
    method setMediaTime_1($now is copy) {
        {
            return $!jf_player.setMediaTime_1($now);
            CATCH { default {
                my $jcaughtN81036 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81036, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81036;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'setMediaTime', $e);
            return JR.i32(-1);
                } else {
                    JR.throw($jcaughtN81036);
                }
            } }
        }
    }
    method start_0() {
        {
            if ($!jf_timeElapsedHelper.isTime_1($!jf_gameTickTimeDelayHelper.jf_startTime)) {
                $!jf_player.start_0();
            }
            CATCH { default {
                my $jcaughtN81281 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81281, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81281;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_START_METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN81281);
                }
            } }
        }
    }
    method stop_0() {
        {
            $!jf_player.stop_0();
            CATCH { default {
                my $jcaughtN81502 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81502, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81502;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'stop', $e);
                } else {
                    JR.throw($jcaughtN81502);
                }
            } }
        }
    }
    method getControl_1($controlType is copy) {
        return $!jf_player.getControl_1($controlType);
    }
    method getControls_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setVolume_2($leftVolume is copy, $rightVolume is copy) {
        my $controllable2 = ($!jf_player);
        $controllable2.setVolume_2($leftVolume, $rightVolume);
    }
    method getPlayerP_0() {
        return $!jf_player;
    }
}


JR.register('org::allbinary::media::audio::PlayerComposite', org::allbinary::media::audio::PlayerComposite);


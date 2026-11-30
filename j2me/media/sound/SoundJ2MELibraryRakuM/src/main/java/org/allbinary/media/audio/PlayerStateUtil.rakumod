# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlayerStateUtil;
my $jsf_PlayerStateUtil__instance = Any;

class org::allbinary::media::audio::PlayerStateUtil is java::lang::Object {
    has $.jf_commonStrings is rw = Any;
    has $.jf_UNREALIZED is rw = Any;
    has $.jf_REALIZED is rw = Any;
    has $.jf_PREFETCHED is rw = Any;
    has $.jf_STARTED is rw = Any;
    has $.jf_CLOSED is rw = Any;

    submethod TWEAK() { $jci_PlayerStateUtil or org::allbinary::media::audio::PlayerStateUtil.jclinit; }

    method jclinit() {
        return if $jci_PlayerStateUtil;
        $jci_PlayerStateUtil = True;
        $jsf_PlayerStateUtil__instance = JR.c('org::allbinary::media::audio::PlayerStateUtil').new.jinit_PlayerStateUtil_0();
    }
    method jsget_instance() is rw { $jci_PlayerStateUtil or org::allbinary::media::audio::PlayerStateUtil.jclinit; $jsf_PlayerStateUtil__instance }

    method initFields_PlayerStateUtil() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_UNREALIZED = 'UNREALIZED';
        $!jf_REALIZED = 'REALIZED';
        $!jf_PREFETCHED = 'PREFETCHED';
        $!jf_STARTED = 'STARTED';
        $!jf_CLOSED = 'CLOSED';
        self;
    }

    method jinit_PlayerStateUtil_0() {
        self.jinit_Object_0();
        self.initFields_PlayerStateUtil();
        self;
    }
    method getInstance_0() {
        $jci_PlayerStateUtil or org::allbinary::media::audio::PlayerStateUtil.jclinit;
        return $jsf_PlayerStateUtil__instance;
    }
    method convert_1($state is copy) {
        if ((JR.same($state, JR.c('javax::microedition::media::Player_jstatics').jsget_UNREALIZED))) {
            return $!jf_UNREALIZED;
        } elsif ((JR.same($state, JR.c('javax::microedition::media::Player_jstatics').jsget_REALIZED))) {
            return $!jf_REALIZED;
        } elsif ((JR.same($state, JR.c('javax::microedition::media::Player_jstatics').jsget_PREFETCHED))) {
            return $!jf_PREFETCHED;
        } elsif ((JR.same($state, JR.c('javax::microedition::media::Player_jstatics').jsget_STARTED))) {
            return $!jf_STARTED;
        } elsif ((JR.same($state, JR.c('javax::microedition::media::Player_jstatics').jsget_CLOSED))) {
            return $!jf_CLOSED;
        }
        return $!jf_commonStrings.jf_UNKNOWN;
    }
}


JR.register('org::allbinary::media::audio::PlayerStateUtil', org::allbinary::media::audio::PlayerStateUtil);


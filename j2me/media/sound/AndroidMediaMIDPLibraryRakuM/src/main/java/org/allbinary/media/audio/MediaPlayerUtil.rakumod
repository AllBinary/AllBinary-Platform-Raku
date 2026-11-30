# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_MediaPlayerUtil;
my $jsf_MediaPlayerUtil__instance = Any;

class org::allbinary::media::audio::MediaPlayerUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_MediaPlayerUtil or org::allbinary::media::audio::MediaPlayerUtil.jclinit; }

    method jclinit() {
        return if $jci_MediaPlayerUtil;
        $jci_MediaPlayerUtil = True;
        $jsf_MediaPlayerUtil__instance = JR.c('org::allbinary::media::audio::MediaPlayerUtil').new.jinit_MediaPlayerUtil_0();
    }
    method jsget_instance() is rw { $jci_MediaPlayerUtil or org::allbinary::media::audio::MediaPlayerUtil.jclinit; $jsf_MediaPlayerUtil__instance }

    method initFields_MediaPlayerUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_MediaPlayerUtil_0() {
        self.jinit_Object_0();
        self.initFields_MediaPlayerUtil();
        self;
    }
    method getInstance_0() {
        $jci_MediaPlayerUtil or org::allbinary::media::audio::MediaPlayerUtil.jclinit;
        return $jsf_MediaPlayerUtil__instance;
    }
    method waitForMediaPlayer_1($mediaPlayer is copy) {
        my $MESSAGE = 'Not Stopped Waiting';
        my $METHOD_NAME = 'wait';
        my $index = 0;
        while (($mediaPlayer.isPlaying_0() && ($index < 50))) {
            $!jf_logUtil.putF_3($MESSAGE, self, $METHOD_NAME);
            JR.c('java::lang::Thread').sleep_1(100);
            JR.inc('INT', $index, 1);
        }
    }
}


JR.register('org::allbinary::media::audio::MediaPlayerUtil', org::allbinary::media::audio::MediaPlayerUtil);


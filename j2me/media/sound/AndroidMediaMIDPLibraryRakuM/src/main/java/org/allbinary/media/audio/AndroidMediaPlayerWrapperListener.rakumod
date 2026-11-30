# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::MediaPlayer_OnBufferingUpdateListener;
need org::allbinary::media::audio::MediaPlayer_OnPreparedListener;
need org::allbinary::media::audio::MediaPlayer_OnErrorListener;
need org::allbinary::media::audio::MediaPlayer_OnCompletionListener;
my $jci_AndroidMediaPlayerWrapperListener;
my $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener;
my $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener;
my $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener;
my $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener;
my $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener;
my $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener;
my $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener;
my $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener;

class org::allbinary::media::audio::AndroidMediaPlayerWrapperListener is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_androidMediaPlayerWrapper is rw = Any;
    has $.jf_mOnBufferingUpdateListener is rw = Any;
    has $.jf_mOnPreparedListener is rw = Any;
    has $.jf_mOnErrorListener is rw = Any;
    has $.jf_mOnCompletionListener is rw = Any;

    submethod TWEAK() { $jci_AndroidMediaPlayerWrapperListener or org::allbinary::media::audio::AndroidMediaPlayerWrapperListener.jclinit; }

    method jclinit() {
        return if $jci_AndroidMediaPlayerWrapperListener;
        $jci_AndroidMediaPlayerWrapperListener = True;
    }

    method initFields_AndroidMediaPlayerWrapperListener() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_androidMediaPlayerWrapper = JR.c('org::allbinary::media::audio::AndroidMediaPlayerWrapper').jsget_NULL_ANDROID_MEDIA_PLAYER_WRAPPER;
        $!jf_mOnBufferingUpdateListener = JR.c('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener').new.jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_1(self);
        $!jf_mOnPreparedListener = JR.c('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener').new.jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_1(self);
        $!jf_mOnErrorListener = JR.c('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener').new.jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_1(self);
        $!jf_mOnCompletionListener = JR.c('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener').new.jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_1(self);
        self;
    }
    method jinit_AndroidMediaPlayerWrapperListener_1($androidMediaPlayerWrapper is copy) {
        self.jinit_Object_0();
        self.initFields_AndroidMediaPlayerWrapperListener();
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
            $!jf_androidMediaPlayerWrapper = $androidMediaPlayerWrapper;
            my $mediaPlayer = $androidMediaPlayerWrapper.getMediaPlayer_0();
            $mediaPlayer.setOnCompletionListener_1($!jf_mOnCompletionListener);
            $mediaPlayer.setOnBufferingUpdateListener_1($!jf_mOnBufferingUpdateListener);
            $mediaPlayer.setOnPreparedListener_1($!jf_mOnPreparedListener);
            $mediaPlayer.setOnErrorListener_1($!jf_mOnErrorListener);
            CATCH { default {
                my $jcaughtN71547 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71547, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71547;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN71547);
                }
            } }
        }
        self;
    }
}

class org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener is java::lang::Object does org::allbinary::media::audio::MediaPlayer_OnBufferingUpdateListener {

    submethod TWEAK() { $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener or org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jclinit; }

    method jclinit() {
        return if $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener;
        $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener = True;
    }

    method initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener() {
        self;
    }

    method jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_0() {
        self.jinit_Object_0();
        self.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener();
        self;
    }
        method onBufferingUpdate_2($mediaPlayer is copy, $i is copy) {
        }
}

class org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener is java::lang::Object does org::allbinary::media::audio::MediaPlayer_OnPreparedListener {

    submethod TWEAK() { $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener or org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jclinit; }

    method jclinit() {
        return if $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener;
        $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener = True;
    }

    method initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener() {
        self;
    }

    method jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_0() {
        self.jinit_Object_0();
        self.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener();
        self;
    }
        method onPrepared_1($mp is copy) {
        }
}

class org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener is java::lang::Object does org::allbinary::media::audio::MediaPlayer_OnErrorListener {

    submethod TWEAK() { $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener or org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jclinit; }

    method jclinit() {
        return if $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener;
        $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener = True;
    }

    method initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener() {
        self;
    }

    method jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_0() {
        self.jinit_Object_0();
        self.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener();
        self;
    }
        method onError_3($mp is copy, $what is copy, $extra is copy) {
            return False;
        }
}

class org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener is java::lang::Object does org::allbinary::media::audio::MediaPlayer_OnCompletionListener {

    submethod TWEAK() { $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener or org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jclinit; }

    method jclinit() {
        return if $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener;
        $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener = True;
    }

    method initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener() {
        self;
    }

    method jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_0() {
        self.jinit_Object_0();
        self.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener();
        self;
    }
        method onCompletion_1($mp is copy) {
        }
}

class org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener is org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener {
    has $.jf_ON_BUFFERING_UPDATE is rw = Any;
    has $.jf_androidMediaPlayerWrapperListener is rw = Any;

    submethod TWEAK() { $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener or org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jclinit; }

    method jclinit() {
        return if $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener;
        $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener = True;
        org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jclinit;
    }

    method initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener() {
            $!jf_ON_BUFFERING_UPDATE = 'onBufferingUpdate()';
        self;
    }
        method jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_1($androidMediaPlayerWrapperListener is copy) {
            self.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_0();
            self.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener();
            $!jf_androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener;
            self;
        }
        method onBufferingUpdate_2($mediaPlayer is copy, $i is copy) {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            $logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Update buffer: ').appendint_1($i).append_1('%').toString_0(), self, $!jf_ON_BUFFERING_UPDATE);
            $!jf_androidMediaPlayerWrapperListener.jf_androidMediaPlayerWrapper.update_1(JR.c('javax::microedition::media::PlayerListener_jstatics').jsget_DEVICE_UNAVAILABLE);
        }
}

class org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener is org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener {
    has $.jf_ON_PREPARE is rw = Any;
    has $.jf_androidMediaPlayerWrapperListener is rw = Any;

    submethod TWEAK() { $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener or org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jclinit; }

    method jclinit() {
        return if $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener;
        $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener = True;
        org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jclinit;
    }

    method initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener() {
            $!jf_ON_PREPARE = 'onPrepare()';
        self;
    }
        method jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_1($androidMediaPlayerWrapperListener is copy) {
            self.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_0();
            self.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener();
            $!jf_androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener;
            self;
        }
        method onPrepared_1($mp is copy) {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $logUtil.putF_3($commonStrings.jf_START, self, $!jf_ON_PREPARE);
            $!jf_androidMediaPlayerWrapperListener.jf_androidMediaPlayerWrapper.update_1(JR.c('javax::microedition::media::PlayerListener_jstatics').jsget_DEVICE_AVAILABLE);
        }
}

class org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener is org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener {
    has $.jf_ON_ERROR is rw = Any;
    has $.jf_androidMediaPlayerWrapperListener is rw = Any;

    submethod TWEAK() { $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener or org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jclinit; }

    method jclinit() {
        return if $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener;
        $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener = True;
        org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jclinit;
    }

    method initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener() {
            $!jf_ON_ERROR = 'onError()';
        self;
    }
        method jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_1($androidMediaPlayerWrapperListener is copy) {
            self.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_0();
            self.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener();
            $!jf_androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener;
            self;
        }
        method onError_3($mp is copy, $what is copy, $extra is copy) {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            $logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1('What: ').appendint_1($what).append_1(' Extra: ').appendint_1($extra).toString_0(), self, $!jf_ON_ERROR);
            $!jf_androidMediaPlayerWrapperListener.jf_androidMediaPlayerWrapper.update_1(JR.c('javax::microedition::media::PlayerListener_jstatics').jsget_ERROR);
            return True;
        }
}

class org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener is org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener {
    has $.jf_ON_COMPLETE is rw = Any;
    has $.jf_androidMediaPlayerWrapperListener is rw = Any;

    submethod TWEAK() { $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener or org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jclinit; }

    method jclinit() {
        return if $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener;
        $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener = True;
        org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jclinit;
    }

    method initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener() {
            $!jf_ON_COMPLETE = 'onComplete()';
        self;
    }
        method jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_1($androidMediaPlayerWrapperListener is copy) {
            self.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_0();
            self.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener();
            $!jf_androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener;
            self;
        }
        method onCompletion_1($mp is copy) {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $logUtil.putF_3($commonStrings.jf_START, self, $!jf_ON_COMPLETE);
            $!jf_androidMediaPlayerWrapperListener.jf_androidMediaPlayerWrapper.update_1(JR.c('javax::microedition::media::PlayerListener_jstatics').jsget_END_OF_MEDIA);
        }
}


JR.register('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener', org::allbinary::media::audio::AndroidMediaPlayerWrapperListener);
JR.register('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener', org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener);
JR.register('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener', org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener);
JR.register('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener', org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener);
JR.register('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener', org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener);
JR.register('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener', org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener);
JR.register('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener', org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener);
JR.register('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener', org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener);
JR.register('org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener', org::allbinary::media::audio::AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener);


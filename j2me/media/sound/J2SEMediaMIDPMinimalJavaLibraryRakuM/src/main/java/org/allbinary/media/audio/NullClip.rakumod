# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need javax::sound::sampled::Clip;
my $jci_NullClip;
my $jsf_NullClip__NULL_CONTROL = Any;

class org::allbinary::media::audio::NullClip is java::lang::Object does javax::sound::sampled::Clip {

    submethod TWEAK() { $jci_NullClip or org::allbinary::media::audio::NullClip.jclinit; }

    method jclinit() {
        return if $jci_NullClip;
        $jci_NullClip = True;
        $jsf_NullClip__NULL_CONTROL = JR.c('org::allbinary::media::audio::NullJ2SEControl').new.jinit_NullJ2SEControl_1(JR.c('javax::sound::sampled::BooleanControl').jsget_Type.jf_MUTE);
    }
    method jsget_NULL_CONTROL() is rw { $jci_NullClip or org::allbinary::media::audio::NullClip.jclinit; $jsf_NullClip__NULL_CONTROL }

    method initFields_NullClip() {
        self;
    }

    method jinit_NullClip_0() {
        self.jinit_Object_0();
        self.initFields_NullClip();
        self;
    }
    method open_4($format is copy, $data is copy, $offset is copy, $bufferSize is copy) {
    }
    method open_1($stream is copy) {
    }
    method getFrameLength_0() {
        return 0;
    }
    method getMicrosecondLength_0() {
        return 0;
    }
    method setFramePosition_1($frames is copy) {
    }
    method setMicrosecondPosition_1($microseconds is copy) {
    }
    method setLoopPoints_2($start is copy, $end is copy) {
    }
    method loop_1($count is copy) {
    }
    method drain_0() {
    }
    method flush_0() {
    }
    method start_0() {
    }
    method stop_0() {
    }
    method isRunning_0() {
        return False;
    }
    method isActive_0() {
        return False;
    }
    method getFormat_0() {
        return JR.c('org::allbinary::media::audio::NullAudioFormat').jsget_NULL_AUDIO_FORMAT;
    }
    method getBufferSize_0() {
        return 0;
    }
    method available_0() {
        return 0;
    }
    method getFramePosition_0() {
        return 0;
    }
    method getLongFramePosition_0() {
        return 0;
    }
    method getMicrosecondPosition_0() {
        return 0;
    }
    method getLevel_0() {
        return JR.f32(0.0e0);
    }
    method getLineInfo_0() {
        return JR.c('javax::sound::sampled::DataLine_Info').new.jinit_Info_2(JR.getClass(self), JR.c('org::allbinary::media::audio::NullAudioFormat').jsget_NULL_AUDIO_FORMAT);
    }
    method open_0() {
    }
    method close_0() {
    }
    method isOpen_0() {
        return False;
    }
    method getControls_0() {
        return JR.newArray(0, Any);
    }
    method isControlSupported_1($control is copy) {
        return False;
    }
    method getControl_1($control is copy) {
        return $jsf_NullClip__NULL_CONTROL;
    }
    method addLineListener_1($listener is copy) {
    }
    method removeLineListener_1($listener is copy) {
    }
}


JR.register('org::allbinary::media::audio::NullClip', org::allbinary::media::audio::NullClip);


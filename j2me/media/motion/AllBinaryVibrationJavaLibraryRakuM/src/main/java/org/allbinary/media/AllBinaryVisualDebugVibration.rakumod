# Generated Code Do Not Modify
# package org.allbinary.media
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::AllBinaryVibrationME;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_AllBinaryVisualDebugVibration;

class org::allbinary::media::AllBinaryVisualDebugVibration is org::allbinary::media::AllBinaryVibrationME does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_displayInfoSingleton is rw = Any;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_VIBRATING is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_anchor is rw = 0;
    has $.jf_width is rw = 0;

    submethod TWEAK() { $jci_AllBinaryVisualDebugVibration or org::allbinary::media::AllBinaryVisualDebugVibration.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryVisualDebugVibration;
        $jci_AllBinaryVisualDebugVibration = True;
        org::allbinary::media::AllBinaryVibrationME.jclinit;
    }

    method initFields_AllBinaryVisualDebugVibration() {
        $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(JR.c('java::lang::Integer').jsget_MAX_VALUE);
        $!jf_VIBRATING = 'Vibrating';
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }

    method jinit_AllBinaryVisualDebugVibration_0() {
        self.jinit_AllBinaryVibrationME_0();
        self.initFields_AllBinaryVisualDebugVibration();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_width = $font.stringWidth_1($!jf_VIBRATING);
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method vibrate_3($duration is copy, $type is copy, $volume is copy) {
        $!jf_timeDelayHelper.jf_delay = $duration;
    }
    method paint_1($graphics is copy) {
        if ($!jf_timeDelayHelper.isTimeTNT_0()) {
            $!jf_timeDelayHelper.jf_delay = JR.c('java::lang::Integer').jsget_MAX_VALUE;
            $!jf_myFontProcessor.process_1($graphics);
            $graphics.drawString_4($!jf_VIBRATING, JR.i32($!jf_displayInfoSingleton.getLastHalfWidth_0() - (JR.shr($!jf_width, 1))), 0, $!jf_anchor);
        }
    }
}


JR.register('org::allbinary::media::AllBinaryVisualDebugVibration', org::allbinary::media::AllBinaryVisualDebugVibration);


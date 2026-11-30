# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::analysis::ColorRangeInterface;
my $jci_ColorRange;

class org::allbinary::media::image::analysis::ColorRange is java::lang::Object does org::allbinary::media::image::analysis::ColorRangeInterface {
    has $.jf_minRed is rw = 0;
    has $.jf_maxRed is rw = 0;
    has $.jf_minGreen is rw = 0;
    has $.jf_maxGreen is rw = 0;
    has $.jf_minBlue is rw = 0;
    has $.jf_maxBlue is rw = 0;

    submethod TWEAK() { $jci_ColorRange or org::allbinary::media::image::analysis::ColorRange.jclinit; }

    method jclinit() {
        return if $jci_ColorRange;
        $jci_ColorRange = True;
    }

    method initFields_ColorRange() {
        self;
    }
    method jinit_ColorRange_0() {
        self.jinit_Object_0();
        self.initFields_ColorRange();
        $!jf_minRed = 0;
        $!jf_maxRed = 0;
        $!jf_minGreen = 0;
        $!jf_maxGreen = 0;
        $!jf_minBlue = 0;
        $!jf_maxBlue = 0;
        self;
    }
    method getMinRed_0() {
        return $!jf_minRed;
    }
    method setMinRed_1($minRed is copy) {
        $!jf_minRed = $minRed;
    }
    method getMaxRed_0() {
        return $!jf_maxRed;
    }
    method setMaxRed_1($maxRed is copy) {
        $!jf_maxRed = $maxRed;
    }
    method getMinGreen_0() {
        return $!jf_minGreen;
    }
    method setMinGreen_1($minGreen is copy) {
        $!jf_minGreen = $minGreen;
    }
    method getMaxGreen_0() {
        return $!jf_maxGreen;
    }
    method setMaxGreen_1($maxGreen is copy) {
        $!jf_maxGreen = $maxGreen;
    }
    method getMinBlue_0() {
        return $!jf_minBlue;
    }
    method setMinBlue_1($minBlue is copy) {
        $!jf_minBlue = $minBlue;
    }
    method getMaxBlue_0() {
        return $!jf_maxBlue;
    }
    method setMaxBlue_1($maxBlue is copy) {
        $!jf_maxBlue = $maxBlue;
    }
    method isInRange_1($color is copy) {
        if ((((((($color.getRed_0() >= self.getMinRed_0()) && ($color.getRed_0() <= self.getMaxRed_0())) && ($color.getGreen_0() >= self.getMinGreen_0())) && ($color.getGreen_0() <= self.getMaxGreen_0())) && ($color.getBlue_0() >= self.getMinBlue_0())) && ($color.getBlue_0() <= self.getMaxBlue_0()))) {
            return True;
        } else {
            return False;
        }
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('getMinRed(): ');
        $stringBuffer.appendint_1(self.getMinRed_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        $stringBuffer.append_1('getMaxRed(): ');
        $stringBuffer.appendint_1(self.getMaxRed_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        $stringBuffer.append_1('getMinGreen(): ');
        $stringBuffer.appendint_1(self.getMinGreen_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        $stringBuffer.append_1('getMaxGreen(): ');
        $stringBuffer.appendint_1(self.getMaxGreen_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        $stringBuffer.append_1('getMinBlue(): ');
        $stringBuffer.appendint_1(self.getMinGreen_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        $stringBuffer.append_1('getMaxBlue(): ');
        $stringBuffer.appendint_1(self.getMaxBlue_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::image::analysis::ColorRange', org::allbinary::media::image::analysis::ColorRange);


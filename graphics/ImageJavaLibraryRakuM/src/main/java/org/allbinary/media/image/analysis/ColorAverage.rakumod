# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
use v6.d;
need JR;
need java::lang::Object;
my $jci_ColorAverage;

class org::allbinary::media::image::analysis::ColorAverage is java::lang::Object {
    has $.jf_avgRed is rw = 0e0;
    has $.jf_avgGreen is rw = 0e0;
    has $.jf_avgBlue is rw = 0e0;

    submethod TWEAK() { $jci_ColorAverage or org::allbinary::media::image::analysis::ColorAverage.jclinit; }

    method jclinit() {
        return if $jci_ColorAverage;
        $jci_ColorAverage = True;
    }

    method initFields_ColorAverage() {
        self;
    }
    method jinit_ColorAverage_0() {
        self.jinit_Object_0();
        self.initFields_ColorAverage();
        self.setAvgRed_1(0);
        self.setAvgGreen_1(0);
        self.setAvgBlue_1(0);
        self;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('getAvgRed(): ');
        $stringBuffer.appendfloat_1(self.getAvgRed_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        $stringBuffer.append_1('getAvgRed(): ');
        $stringBuffer.appendfloat_1(self.getAvgRed_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        $stringBuffer.append_1('getAvgGreen(): ');
        $stringBuffer.appendfloat_1(self.getAvgGreen_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        return $stringBuffer.toString_0();
    }
    method getAvgRed_0() {
        return $!jf_avgRed;
    }
    method setAvgRed_1($avgRed is copy) {
        $!jf_avgRed = $avgRed;
    }
    method getAvgGreen_0() {
        return $!jf_avgGreen;
    }
    method setAvgGreen_1($avgGreen is copy) {
        $!jf_avgGreen = $avgGreen;
    }
    method getAvgBlue_0() {
        return $!jf_avgBlue;
    }
    method setAvgBlue_1($avgBlue is copy) {
        $!jf_avgBlue = $avgBlue;
    }
}


JR.register('org::allbinary::media::image::analysis::ColorAverage', org::allbinary::media::image::analysis::ColorAverage);


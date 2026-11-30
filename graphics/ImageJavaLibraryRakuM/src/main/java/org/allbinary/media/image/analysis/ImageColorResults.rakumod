# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageColorResults;

class org::allbinary::media::image::analysis::ImageColorResults is java::lang::Object {
    has $.jf_colorRange is rw = Any;
    has $.jf_colorAverage is rw = Any;

    submethod TWEAK() { $jci_ImageColorResults or org::allbinary::media::image::analysis::ImageColorResults.jclinit; }

    method jclinit() {
        return if $jci_ImageColorResults;
        $jci_ImageColorResults = True;
    }

    method initFields_ImageColorResults() {
        self;
    }
    method jinit_ImageColorResults_0() {
        self.jinit_Object_0();
        self.initFields_ImageColorResults();
        self.setColorRange_1(JR.c('org::allbinary::media::image::analysis::ColorRange').new.jinit_ColorRange_0());
        self.getColorRange_0().setMaxRed_1(JR.i32(-1));
        self.getColorRange_0().setMaxGreen_1(JR.i32(-1));
        self.getColorRange_0().setMaxBlue_1(JR.i32(-1));
        self.getColorRange_0().setMinRed_1(256);
        self.getColorRange_0().setMinGreen_1(256);
        self.getColorRange_0().setMinBlue_1(256);
        self.setColorAverage_1(JR.c('org::allbinary::media::image::analysis::ColorAverage').new.jinit_ColorAverage_0());
        self;
    }
    method getColorRange_0() {
        return $!jf_colorRange;
    }
    method setColorRange_1($colorRange is copy) {
        $!jf_colorRange = $colorRange;
    }
    method getColorAverage_0() {
        return $!jf_colorAverage;
    }
    method setColorAverage_1($colorAverage is copy) {
        $!jf_colorAverage = $colorAverage;
    }
}


JR.register('org::allbinary::media::image::analysis::ImageColorResults', org::allbinary::media::image::analysis::ImageColorResults);


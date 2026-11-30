# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageColorRangeResults;

class org::allbinary::media::image::analysis::ImageColorRangeResults is java::lang::Object {
    has $.jf_colorRangeInterface is rw = Any;
    has $.jf_matchingPixelsChecked is rw = 0;
    has $.jf_totalPixelsChecked is rw = 0;

    submethod TWEAK() { $jci_ImageColorRangeResults or org::allbinary::media::image::analysis::ImageColorRangeResults.jclinit; }

    method jclinit() {
        return if $jci_ImageColorRangeResults;
        $jci_ImageColorRangeResults = True;
    }

    method initFields_ImageColorRangeResults() {
        self;
    }
    method jinit_ImageColorRangeResults_0() {
        self.jinit_Object_0();
        self.initFields_ImageColorRangeResults();
        self.setColorRangeInterface_1(JR.c('org::allbinary::media::image::analysis::ColorRange').new.jinit_ColorRange_0());
        self;
    }
    method getColorRangeInterface_0() {
        return $!jf_colorRangeInterface;
    }
    method setColorRangeInterface_1($colorRangeInterface is copy) {
        $!jf_colorRangeInterface = $colorRangeInterface;
    }
    method getMatchingPixelsChecked_0() {
        return $!jf_matchingPixelsChecked;
    }
    method setMatchingPixelsChecked_1($matchingPixelsChecked is copy) {
        $!jf_matchingPixelsChecked = $matchingPixelsChecked;
    }
    method addMatchingPixelsChecked_0() {
        JR.inc('LONG', $!jf_matchingPixelsChecked, 1);
    }
    method getTotalPixelsChecked_0() {
        return $!jf_totalPixelsChecked;
    }
    method addTotalPixelsChecked_0() {
        JR.inc('LONG', $!jf_totalPixelsChecked, 1);
    }
    method setTotalPixelsChecked_1($totalPixelsChecked is copy) {
        $!jf_totalPixelsChecked = $totalPixelsChecked;
    }
    method getPercent_0() {
        return (JR.f32(JR.ddiv(JR.f32(self.getMatchingPixelsChecked_0()), JR.f32(self.getTotalPixelsChecked_0()))));
    }
}


JR.register('org::allbinary::media::image::analysis::ImageColorRangeResults', org::allbinary::media::image::analysis::ImageColorRangeResults);


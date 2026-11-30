# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageAnalysisResults;

class org::allbinary::media::image::analysis::ImageAnalysisResults is java::lang::Object {
    has $.jf_imageColorRangeResults is rw = Any;
    has $.jf_imageColorResults is rw = Any;
    has $.jf_averageAmbientLevel is rw = 0e0;

    submethod TWEAK() { $jci_ImageAnalysisResults or org::allbinary::media::image::analysis::ImageAnalysisResults.jclinit; }

    method jclinit() {
        return if $jci_ImageAnalysisResults;
        $jci_ImageAnalysisResults = True;
    }

    method initFields_ImageAnalysisResults() {
        self;
    }
    method jinit_ImageAnalysisResults_0() {
        self.jinit_Object_0();
        self.initFields_ImageAnalysisResults();
        $!jf_imageColorRangeResults = JR.c('org::allbinary::media::image::analysis::ImageColorRangeResults').new.jinit_ImageColorRangeResults_0();
        $!jf_imageColorResults = JR.c('org::allbinary::media::image::analysis::ImageColorResults').new.jinit_ImageColorResults_0();
        self;
    }
    method getImageColorRangeResults_0() {
        return $!jf_imageColorRangeResults;
    }
    method setImageColorRangeResults_1($imageColorRangeResults is copy) {
        $!jf_imageColorRangeResults = $imageColorRangeResults;
    }
    method getAverageAmbientLevel_0() {
        return $!jf_averageAmbientLevel;
    }
    method setAverageAmbientLevel_1($averageAmbientLevel is copy) {
        $!jf_averageAmbientLevel = $averageAmbientLevel;
    }
    method getImageColorResults_0() {
        return $!jf_imageColorResults;
    }
    method setImageColorResults_1($imageColorResults is copy) {
        $!jf_imageColorResults = $imageColorResults;
    }
}


JR.register('org::allbinary::media::image::analysis::ImageAnalysisResults', org::allbinary::media::image::analysis::ImageAnalysisResults);


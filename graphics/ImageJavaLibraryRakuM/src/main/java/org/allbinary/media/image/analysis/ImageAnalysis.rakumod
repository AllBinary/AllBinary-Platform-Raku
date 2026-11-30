# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageAnalysis;
my $jsf_ImageAnalysis__instance = Any;

class org::allbinary::media::image::analysis::ImageAnalysis is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ImageAnalysis or org::allbinary::media::image::analysis::ImageAnalysis.jclinit; }

    method jclinit() {
        return if $jci_ImageAnalysis;
        $jci_ImageAnalysis = True;
        $jsf_ImageAnalysis__instance = JR.c('org::allbinary::media::image::analysis::ImageAnalysis').new.jinit_ImageAnalysis_0();
    }
    method jsget_instance() is rw { $jci_ImageAnalysis or org::allbinary::media::image::analysis::ImageAnalysis.jclinit; $jsf_ImageAnalysis__instance }

    method initFields_ImageAnalysis() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_ImageAnalysis or org::allbinary::media::image::analysis::ImageAnalysis.jclinit;
        return $jsf_ImageAnalysis__instance;
    }
    method jinit_ImageAnalysis_0() {
        self.jinit_Object_0();
        self.initFields_ImageAnalysis();
        self;
    }
    multi method process_2($bufferedImageArray is copy where { !.defined || $_ ~~ Positional }, $colorRangeInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::media::image::analysis::ColorRangeInterface')) }) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START) ~ JR.s($colorRangeInterface.toString_0())), self, $commonStrings.jf_PROCESS);
        my $imageAnalysisResultsArray = JR.newArray($bufferedImageArray.elems, Any);
        {
            my $index = 0;
            loop (; ($index < $bufferedImageArray.elems); JR.inc('INT', $index, 1)) {
            $imageAnalysisResultsArray[$index] = JR.c('org::allbinary::media::image::analysis::ImageAnalysis').process_2($bufferedImageArray[$index], $colorRangeInterface);
        }
        }
        return $imageAnalysisResultsArray;
    }
    multi method process_2($bufferedImage is copy where { !.defined || JR.instanceOf($_, JR.c('java::awt::image::BufferedImage')) }, $colorRangeInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::media::image::analysis::ColorRangeInterface')) }) {
        $jci_ImageAnalysis or org::allbinary::media::image::analysis::ImageAnalysis.jclinit;
        my $imageAnalysisResults = JR.c('org::allbinary::media::image::analysis::ImageAnalysisResults').new.jinit_ImageAnalysisResults_0();
        my $redTotal = 0;
        my $greenTotal = 0;
        my $blueTotal = 0;
        {
            my $indexY = 0;
            loop (; ($indexY < $bufferedImage.getHeight_0()); JR.inc('INT', $indexY, 1)) {
            {
                my $indexX = 0;
                loop (; ($indexX < $bufferedImage.getWidth_0()); JR.inc('INT', $indexX, 1)) {
                my $keyInteger = JR.c('java::lang::Integer').valueOf_1($bufferedImage.getRGB_2($indexX, $indexY));
                my $colorCacheable = JR.c('org::allbinary::graphics::color::ColorCacheFactory').getInstance_0().get_1($keyInteger);
                my $color = $colorCacheable.getColor_0();
                JR.c('org::allbinary::media::image::analysis::ImageAnalysis').processColorRangeResults_3($imageAnalysisResults, $colorRangeInterface, $color);
                JR.c('org::allbinary::media::image::analysis::ImageAnalysis').processImageColorResults_3($imageAnalysisResults.getImageColorResults_0(), $colorRangeInterface, $color);
                $redTotal = JR.i64($redTotal + $color.getRed_0());
                $greenTotal = JR.i64($greenTotal + $color.getGreen_0());
                $blueTotal = JR.i64($blueTotal + $color.getBlue_0());
            }
            }
        }
        }
        my $totalPixels = $imageAnalysisResults.getImageColorRangeResults_0().getTotalPixelsChecked_0();
        my $colorAverage = $imageAnalysisResults.getImageColorResults_0().getColorAverage_0();
        $colorAverage.setAvgRed_1(JR.f32(JR.ddiv(JR.f32($redTotal), JR.f32($totalPixels))));
        $colorAverage.setAvgGreen_1(JR.f32(JR.ddiv(JR.f32($greenTotal), JR.f32($totalPixels))));
        $colorAverage.setAvgBlue_1(JR.f32(JR.ddiv(JR.f32($blueTotal), JR.f32($totalPixels))));
        return $imageAnalysisResults;
    }
    method processColorRangeResults_3($imageAnalysisResults is copy, $colorRangeInterface is copy, $color is copy) {
        $jci_ImageAnalysis or org::allbinary::media::image::analysis::ImageAnalysis.jclinit;
        if ($colorRangeInterface.isInRange_1($color)) {
            $imageAnalysisResults.getImageColorRangeResults_0().addMatchingPixelsChecked_0();
        } else {
        }
        $imageAnalysisResults.getImageColorRangeResults_0().addTotalPixelsChecked_0();
    }
    method processImageColorResults_3($imageColorResults is copy, $colorRangeInterface is copy, $color is copy) {
        $jci_ImageAnalysis or org::allbinary::media::image::analysis::ImageAnalysis.jclinit;
        if (($color.getRed_0() < $imageColorResults.getColorRange_0().getMinRed_0())) {
            $imageColorResults.getColorRange_0().setMinRed_1($color.getRed_0());
        }
        if (($color.getGreen_0() < $imageColorResults.getColorRange_0().getMinGreen_0())) {
            $imageColorResults.getColorRange_0().setMinGreen_1($color.getGreen_0());
        }
        if (($color.getBlue_0() < $imageColorResults.getColorRange_0().getMinBlue_0())) {
            $imageColorResults.getColorRange_0().setMinBlue_1($color.getBlue_0());
        }
        if (($color.getRed_0() > $imageColorResults.getColorRange_0().getMaxRed_0())) {
            $imageColorResults.getColorRange_0().setMaxRed_1($color.getRed_0());
        }
        if (($color.getGreen_0() > $imageColorResults.getColorRange_0().getMaxGreen_0())) {
            $imageColorResults.getColorRange_0().setMaxGreen_1($color.getGreen_0());
        }
        if (($color.getBlue_0() > $imageColorResults.getColorRange_0().getMaxBlue_0())) {
            $imageColorResults.getColorRange_0().setMaxBlue_1($color.getBlue_0());
        }
    }
}


JR.register('org::allbinary::media::image::analysis::ImageAnalysis', org::allbinary::media::image::analysis::ImageAnalysis);


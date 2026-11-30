# Generated Code Do Not Modify
# package org.allbinary.media.image.search
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageComparisonSearch;

class org::allbinary::media::image::search::ImageComparisonSearch is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_isSameHeight is rw = False;
    has $.jf_isSameWidth is rw = False;
    has $.jf_pixelsThatMatch is rw = 0;
    has $.jf_pixelsIgnored is rw = 0;
    has $.jf_imageHeight is rw = 0;
    has $.jf_imageWidth is rw = 0;
    has $.jf_tolerance is rw = 0;
    has $.jf_nonMatchingPixelVector is rw = Any;
    has $.jf_bufferedImages is rw = Any;
    has $.jf_matchingPercent is rw = 0e0;

    submethod TWEAK() { $jci_ImageComparisonSearch or org::allbinary::media::image::search::ImageComparisonSearch.jclinit; }

    method jclinit() {
        return if $jci_ImageComparisonSearch;
        $jci_ImageComparisonSearch = True;
    }

    method initFields_ImageComparisonSearch() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_matchingPercent = JR.f32(JR.i32(-1));
        self;
    }
    method jinit_ImageComparisonSearch_3($bufferedImage is copy, $bufferedImage2 is copy, $tolerance is copy) {
        self.jinit_Object_0();
        self.initFields_ImageComparisonSearch();
        $!jf_nonMatchingPixelVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self.setBufferedImages_1(JR.newArray(2, Any));
        self.getBufferedImages_0()[0] = $bufferedImage;
        self.getBufferedImages_0()[1] = $bufferedImage2;
        $!jf_imageHeight = $bufferedImage.getHeight_0();
        $!jf_imageWidth = $bufferedImage.getWidth_0();
        if (($bufferedImage.getHeight_0() != $bufferedImage2.getHeight_0())) {
            $!jf_isSameHeight = False;
            if (($!jf_imageHeight > $bufferedImage2.getHeight_0())) {
                $!jf_imageHeight = $bufferedImage2.getHeight_0();
            }
        } else {
            $!jf_isSameHeight = True;
        }
        if (($bufferedImage.getWidth_0() != $bufferedImage2.getWidth_0())) {
            $!jf_isSameWidth = False;
            if (($!jf_imageWidth > $bufferedImage2.getWidth_0())) {
                $!jf_imageWidth = $bufferedImage2.getWidth_0();
            }
        } else {
            $!jf_isSameWidth = True;
        }
        if (((!$!jf_isSameWidth) || (!$!jf_isSameHeight))) {
            my $imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
            $!jf_logUtil.putF_3('Images were not the same size? Most likely a resolution change.', self, $!jf_commonStrings.jf_CONSTRUCTOR);
            $!jf_logUtil.putF_3((JR.s('1: ') ~ JR.s($imageUtil.toString_1($bufferedImage))), self, $!jf_commonStrings.jf_CONSTRUCTOR);
            $!jf_logUtil.putF_3((JR.s('2: ') ~ JR.s($imageUtil.toString_1($bufferedImage2))), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method getMatchingPercent_0() {
        if (($!jf_matchingPercent == JR.f32(JR.i32(-1)))) {
            $!jf_matchingPercent = JR.f32(JR.ddiv(JR.f32($!jf_pixelsThatMatch), JR.f32((JR.i32($!jf_imageWidth * $!jf_imageHeight)))));
        }
        return $!jf_matchingPercent;
    }
    method add_1($pixel is copy) {
        $!jf_nonMatchingPixelVector.add_1($pixel);
    }
    method getNonMatchingPixelVector_0() {
        return $!jf_nonMatchingPixelVector;
    }
    method toString_0() {
        return (JR.s((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s('ImageComparisonInfo: ') ~ JR.s(' Number Of Matching Pixels: '))) ~ JR.str($!jf_pixelsThatMatch))) ~ JR.s("\nNumber Of Non-Matching Pixels: "))) ~ JR.str(self.getNonMatchingPixelVector_0().size_0()))) ~ JR.s("\nNumber Of Pixels Ignored: "))) ~ JR.str($!jf_pixelsIgnored))) ~ JR.s("\nMatching Percentage: "))) ~ JR.floatString(self.getMatchingPercent_0()));
    }
    method getBufferedImages_0() {
        return $!jf_bufferedImages;
    }
    method setBufferedImages_1($bufferedImages is copy) {
        $!jf_bufferedImages = $bufferedImages;
    }
    method getTolerance_0() {
        return $!jf_tolerance;
    }
    method setTolerance_1($tolerance is copy) {
        $!jf_tolerance = $tolerance;
    }
}


JR.register('org::allbinary::media::image::search::ImageComparisonSearch', org::allbinary::media::image::search::ImageComparisonSearch);


# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageComparisonResult;

class org::allbinary::media::image::comparison::ImageComparisonResult is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_bufferedImages is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_isSameHeight is rw = False;
    has $.jf_isSameWidth is rw = False;
    has $.jf_imageHeight is rw = 0;
    has $.jf_imageWidth is rw = 0;
    has $.jf_nonMatchingPixelVector is rw = Any;
    has $.jf_frameOne is rw = Any;
    has $.jf_frameTwo is rw = Any;
    has $.jf_pixelsThatMatch is rw = 0;
    has $.jf_pixelsIgnored is rw = 0;
    has $.jf_tolerance is rw = 0;
    has $.jf_matchingPercent is rw = 0e0;

    submethod TWEAK() { $jci_ImageComparisonResult or org::allbinary::media::image::comparison::ImageComparisonResult.jclinit; }

    method jclinit() {
        return if $jci_ImageComparisonResult;
        $jci_ImageComparisonResult = True;
    }

    method initFields_ImageComparisonResult() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_bufferedImages = JR.newArray(2, Any);
        $!jf_matchingPercent = JR.f32(JR.i32(-1));
        self;
    }
    method jinit_ImageComparisonResult_6($name is copy, $bufferedImage is copy, $bufferedImage2 is copy, $frameOne is copy, $frameTwo is copy, $tolerance is copy) {
        self.jinit_Object_0();
        self.initFields_ImageComparisonResult();
        $!jf_name = $name;
        $!jf_nonMatchingPixelVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_bufferedImages[0] = $bufferedImage;
        $!jf_bufferedImages[1] = $bufferedImage2;
        $!jf_frameOne = $frameOne;
        $!jf_frameTwo = $frameTwo;
        self.setTolerance_1(0);
        my $imageHeight = $bufferedImage.getHeight_0();
        my $imageWidth = $bufferedImage.getWidth_0();
        if (($bufferedImage.getHeight_0() != $bufferedImage2.getHeight_0())) {
            $!jf_isSameHeight = False;
            if (($imageHeight > $bufferedImage2.getHeight_0())) {
                $imageHeight = $bufferedImage2.getHeight_0();
            }
        } else {
            $!jf_isSameHeight = True;
        }
        if (($bufferedImage.getWidth_0() != $bufferedImage2.getWidth_0())) {
            $!jf_isSameWidth = False;
            if (($imageWidth > $bufferedImage2.getWidth_0())) {
                $imageWidth = $bufferedImage2.getWidth_0();
            }
        } else {
            $!jf_isSameWidth = True;
        }
        $!jf_imageWidth = $imageWidth;
        $!jf_imageHeight = $imageHeight;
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
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('ImageComparisonInfo: ').append_1($!jf_name).append_1(' Number Of Matching Pixels: ').appendint_1($!jf_pixelsThatMatch).append_1("\nNumber Of Non-Matching Pixels: ").appendint_1(self.getNonMatchingPixelVector_0().size_0()).append_1("\nNumber Of Pixels Ignored: ").appendint_1($!jf_pixelsIgnored).append_1("\nMatching Percentage: ").appendfloat_1(self.getMatchingPercent_0()).toString_0();
    }
    method getBufferedImages_0() {
        return $!jf_bufferedImages;
    }
    method getTolerance_0() {
        return $!jf_tolerance;
    }
    method setTolerance_1($tolerance is copy) {
        $!jf_tolerance = $tolerance;
    }
    method getFrameOne_0() {
        return $!jf_frameOne;
    }
    method getFrameTwo_0() {
        return $!jf_frameTwo;
    }
}


JR.register('org::allbinary::media::image::comparison::ImageComparisonResult', org::allbinary::media::image::comparison::ImageComparisonResult);


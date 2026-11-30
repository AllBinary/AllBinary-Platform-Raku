# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImagesRatioUtil;
my $jsf_ImagesRatioUtil__instance = Any;

class org::allbinary::media::image::ImagesRatioUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_imageUtil is rw = Any;

    submethod TWEAK() { $jci_ImagesRatioUtil or org::allbinary::media::image::ImagesRatioUtil.jclinit; }

    method jclinit() {
        return if $jci_ImagesRatioUtil;
        $jci_ImagesRatioUtil = True;
        $jsf_ImagesRatioUtil__instance = JR.c('org::allbinary::media::image::ImagesRatioUtil').new.jinit_ImagesRatioUtil_0();
    }
    method jsget_instance() is rw { $jci_ImagesRatioUtil or org::allbinary::media::image::ImagesRatioUtil.jclinit; $jsf_ImagesRatioUtil__instance }

    method initFields_ImagesRatioUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_ImagesRatioUtil or org::allbinary::media::image::ImagesRatioUtil.jclinit;
        return $jsf_ImagesRatioUtil__instance;
    }
    method jinit_ImagesRatioUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImagesRatioUtil();
        self;
    }
    method isEqual_2($bufferedImageArray is copy, $totalImages is copy) {
        my $end = $totalImages;
        if (($bufferedImageArray.elems < $totalImages)) {
            $end = $bufferedImageArray.elems;
        }
        my $ratio = (JR.ddiv(JR.d($bufferedImageArray[0].getWidth_0()), JR.d($bufferedImageArray[0].getHeight_0())));
        {
            my $index = 1;
            loop (; ($index < $end); JR.inc('INT', $index, 1)) {
            if (($ratio != (JR.ddiv(JR.d($bufferedImageArray[$index].getWidth_0()), JR.d($bufferedImageArray[$index].getHeight_0()))))) {
                return False;
            }
        }
        }
        return True;
    }
    method getAverage_2($bufferedImageArray is copy, $totalImages is copy) {
        my $ratio = 0.0e0;
        my $end = $totalImages;
        if (($bufferedImageArray.elems < $totalImages)) {
            $end = $bufferedImageArray.elems;
        }
        {
            my $index = 0;
            loop (; ($index < $end); JR.inc('INT', $index, 1)) {
            $ratio = ($ratio + (JR.ddiv(JR.d($bufferedImageArray[$index].getWidth_0()), JR.d($bufferedImageArray[$index].getHeight_0()))));
        }
        }
        return (JR.ddiv($ratio, JR.d($end)));
    }
    method fudge_2($bufferedImage is copy, $ratio is copy) {
        my $imageRatio = (JR.ddiv(JR.d($bufferedImage.getWidth_0()), JR.d($bufferedImage.getHeight_0())));
        my $point = JR.c('org::allbinary::media::image::Point').new.jinit_Point_0();
        my $newHeight = $bufferedImage.getHeight_0();
        my $newWidth = $bufferedImage.getWidth_0();
        if (($ratio > $imageRatio)) {
            $newWidth = JR.d2i(((JR.d($bufferedImage.getHeight_0()) * $ratio)));
            $point.jf_x = JR.idiv((JR.i32($newWidth - $bufferedImage.getWidth_0())), 2);
        } else {
            $newHeight = JR.d2i((JR.ddiv(JR.d($bufferedImage.getWidth_0()), $ratio)));
            $point.jf_y = JR.idiv((JR.i32($newHeight - $bufferedImage.getHeight_0())), 2);
        }
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s($commonLabels.jf_WIDTH_LABEL) ~ JR.str($bufferedImage.getWidth_0()))) ~ JR.s(' newWidth: '))) ~ JR.str($newWidth))) ~ JR.s($commonLabels.jf_HEIGHT_LABEL))) ~ JR.str($bufferedImage.getHeight_0()))) ~ JR.s(' newHeight: '))) ~ JR.str($newHeight))) ~ JR.s(' needed ratio: '))) ~ JR.str((JR.ddiv(JR.d($newWidth), JR.d($newHeight))))), self, 'fudge');
        my $newBufferedImage = $!jf_imageUtil.create_2($newWidth, $newHeight);
        my $g = $newBufferedImage.createGraphics_0();
        if (($point.jf_x > 0)) {
            my $firstColumnBufferedImage = $bufferedImage.getSubimage_4(0, 0, 1, $bufferedImage.getHeight_0());
            my $lastColumnBufferedImage = $bufferedImage.getSubimage_4(JR.i32($bufferedImage.getWidth_0() - 1), 0, 1, $bufferedImage.getHeight_0());
            $!jf_logUtil.putF_3('Draw some columns to fill in gap', self, 'fudge');
            {
                my $index = 0;
                loop (; ($index < $point.jf_x); JR.inc('INT', $index, 1)) {
                $g.drawImage_4($firstColumnBufferedImage, $index, 0, Any);
                $g.drawImage_4($lastColumnBufferedImage, JR.i32($newWidth - $index), 0, Any);
            }
            }
        }
        if (($point.jf_y > 0)) {
            my $firstRowBufferedImage = $bufferedImage.getSubimage_4(0, 0, $bufferedImage.getWidth_0(), 1);
            my $lastRowBufferedImage = $bufferedImage.getSubimage_4(0, JR.i32($bufferedImage.getHeight_0() - 1), $bufferedImage.getWidth_0(), 1);
            $!jf_logUtil.putF_3('Draw some rows to fill in gap', self, 'fudge');
            {
                my $index = 0;
                loop (; ($index < $point.jf_y); JR.inc('INT', $index, 1)) {
                $g.drawImage_4($firstRowBufferedImage, 0, $index, Any);
                $g.drawImage_4($lastRowBufferedImage, 0, JR.i32($newHeight - $index), Any);
            }
            }
        }
        $g.drawImage_6($bufferedImage, $point.jf_x, $point.jf_y, $bufferedImage.getWidth_0(), $bufferedImage.getHeight_0(), Any);
        return $newBufferedImage;
    }
    method fudge_3($bufferedImageArray is copy, $totalImages is copy, $ratio is copy) {
        my $end = $totalImages;
        if (($bufferedImageArray.elems < $totalImages)) {
            $end = $bufferedImageArray.elems;
        }
        my $fudgedBufferedImageArray = JR.newArray($end, Any);
        {
            my $index = 0;
            loop (; ($index < $end); JR.inc('INT', $index, 1)) {
            $fudgedBufferedImageArray[$index] = self.fudge_2($bufferedImageArray[$index], $ratio);
        }
        }
        return $fudgedBufferedImageArray;
    }
}


JR.register('org::allbinary::media::image::ImagesRatioUtil', org::allbinary::media::image::ImagesRatioUtil);


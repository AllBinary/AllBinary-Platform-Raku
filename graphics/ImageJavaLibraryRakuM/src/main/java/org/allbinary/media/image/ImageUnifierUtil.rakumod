# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageUnifierUtil;
my $jsf_ImageUnifierUtil__instance = Any;

class org::allbinary::media::image::ImageUnifierUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_imageUtil is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierUtil or org::allbinary::media::image::ImageUnifierUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierUtil;
        $jci_ImageUnifierUtil = True;
        $jsf_ImageUnifierUtil__instance = JR.c('org::allbinary::media::image::ImageUnifierUtil').new.jinit_ImageUnifierUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageUnifierUtil or org::allbinary::media::image::ImageUnifierUtil.jclinit; $jsf_ImageUnifierUtil__instance }

    method initFields_ImageUnifierUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_ImageUnifierUtil or org::allbinary::media::image::ImageUnifierUtil.jclinit;
        return $jsf_ImageUnifierUtil__instance;
    }
    method jinit_ImageUnifierUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageUnifierUtil();
        self;
    }
    method getDefaultConfiguration_0() {
        my $ge = JR.c('org::allbinary::media::image::GraphicsEnvironment').getLocalGraphicsEnvironment_0();
        my $gd = $ge.getDefaultScreenDevice_0();
        return $gd.getDefaultConfiguration_0();
    }
    method getImage_2($bufferedImageArray is copy, $imageUnifierProperties is copy) {
        my $newBufferedImage = $!jf_imageUtil.create_2($imageUnifierProperties.getWidth_0(), $imageUnifierProperties.getHeight_0());
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s('Setting Image - ') ~ JR.s($commonLabels.jf_WIDTH_LABEL))) ~ JR.str($newBufferedImage.getWidth_0()))) ~ JR.s($commonLabels.jf_HEIGHT_LABEL))) ~ JR.str($newBufferedImage.getHeight_0())), self, 'getImage');
        my $g = $newBufferedImage.createGraphics_0();
        my $columnIndex = 0;
        my $rowIndex = 0;
        {
            my $index = 0;
            loop (; ($index < $bufferedImageArray.elems); JR.inc('INT', $index, 1)) {
            my $x = JR.i32($imageUnifierProperties.getImageUnifierCell_0().getWidth_0().intValue_0() * JR.postInc('INT', $columnIndex, 1));
            my $y = JR.i32($imageUnifierProperties.getImageUnifierCell_0().getHeight_0().intValue_0() * $rowIndex);
            $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s((JR.s('Adding Image: ') ~ JR.str($index))) ~ JR.s(' x: '))) ~ JR.str($x))) ~ JR.s(' y: '))) ~ JR.str($y)), self, 'getImage');
            $g.drawImage_6($bufferedImageArray[$index], $x, $y, $imageUnifierProperties.getImageUnifierCell_0().getWidth_0().intValue_0(), $imageUnifierProperties.getImageUnifierCell_0().getHeight_0().intValue_0(), Any);
            my $totalColumnsMinusOne = (JR.i32($imageUnifierProperties.getColumns_0().intValue_0() - 1));
            if (($columnIndex > $totalColumnsMinusOne)) {
                JR.inc('INT', $rowIndex, 1);
                $columnIndex = 0;
            }
        }
        }
        $g.dispose_0();
        return $newBufferedImage;
    }
}


JR.register('org::allbinary::media::image::ImageUnifierUtil', org::allbinary::media::image::ImageUnifierUtil);


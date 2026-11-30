# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_MirrorImageUtil;
my $jsf_MirrorImageUtil__instance = Any;

class org::allbinary::media::image::MirrorImageUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_imageUtil is rw = Any;

    submethod TWEAK() { $jci_MirrorImageUtil or org::allbinary::media::image::MirrorImageUtil.jclinit; }

    method jclinit() {
        return if $jci_MirrorImageUtil;
        $jci_MirrorImageUtil = True;
        $jsf_MirrorImageUtil__instance = JR.c('org::allbinary::media::image::MirrorImageUtil').new.jinit_MirrorImageUtil_0();
    }
    method jsget_instance() is rw { $jci_MirrorImageUtil or org::allbinary::media::image::MirrorImageUtil.jclinit; $jsf_MirrorImageUtil__instance }

    method initFields_MirrorImageUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_MirrorImageUtil or org::allbinary::media::image::MirrorImageUtil.jclinit;
        return $jsf_MirrorImageUtil__instance;
    }
    method jinit_MirrorImageUtil_0() {
        self.jinit_Object_0();
        self.initFields_MirrorImageUtil();
        self;
    }
    method getImage_3($bufferedImage is copy, $verticle is copy, $horizontal is copy) {
        $!jf_logUtil.putF_3('Starting', self, 'getImage');
        my $newBufferedImage = $!jf_imageUtil.create_2($bufferedImage.getWidth_1(Any), $bufferedImage.getHeight_1(Any));
        my $g = $newBufferedImage.createGraphics_0();
        if ($verticle) {
            my $tx = JR.c('java::awt::geom::AffineTransform').getScaleInstance_2(1, JR.i32(-1));
            $tx.translate_2(0, (-$bufferedImage.getHeight_1(Any)));
            my $op = JR.c('java::awt::image::AffineTransformOp').new.jinit_AffineTransformOp_2($tx, JR.c('java::awt::image::AffineTransformOp').jsget_TYPE_NEAREST_NEIGHBOR);
            $bufferedImage = $op.filter_2($bufferedImage, Any);
        }
        if ($horizontal) {
            my $tx = JR.c('java::awt::geom::AffineTransform').getScaleInstance_2(JR.i32(-1), 1);
            $tx.translate_2((-$bufferedImage.getWidth_1(Any)), 0);
            my $op = JR.c('java::awt::image::AffineTransformOp').new.jinit_AffineTransformOp_2($tx, JR.c('java::awt::image::AffineTransformOp').jsget_TYPE_NEAREST_NEIGHBOR);
            $bufferedImage = $op.filter_2($bufferedImage, Any);
        }
        $g.drawImage_6($bufferedImage, 0, 0, $bufferedImage.getWidth_1(Any), $bufferedImage.getHeight_1(Any), Any);
        $g.dispose_0();
        return $newBufferedImage;
    }
    method getImages_3($bufferedImage is copy, $verticle is copy, $horizontal is copy) {
        my $width = $bufferedImage.getWidth_0();
        my $height = $bufferedImage.getHeight_0();
        my $cellHeight = $height;
        my $cellWidth = $height;
        my $numberOfFramesPerOrientation = JR.idiv($width, $cellWidth);
        my $numberOfFrames = $numberOfFramesPerOrientation;
        if ($verticle) {
            $numberOfFrames = JR.i32($numberOfFrames * 2);
        }
        if ($horizontal) {
            $numberOfFrames = JR.i32($numberOfFrames * 2);
        }
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('numberOfFramesPerOrientation: ') ~ JR.str($numberOfFramesPerOrientation))) ~ JR.s(' numberOfFrames: '))) ~ JR.str($numberOfFrames)), self, 'getImages');
        my $bufferedImageArray = JR.newArray($numberOfFrames, Any);
        my $y = 0;
        {
            my $index = 0;
            loop (; ($index < $numberOfFramesPerOrientation); JR.inc('INT', $index, 1)) {
            my $x = JR.i32($index * $cellWidth);
            $bufferedImageArray[$index] = $bufferedImage.getSubimage_4($x, $y, $cellWidth, $cellHeight);
        }
        }
        {
            my $index = 0;
            loop (; ($index < $numberOfFramesPerOrientation); JR.inc('INT', $index, 1)) {
            $bufferedImageArray[JR.i32($index + $numberOfFramesPerOrientation)] = self.getImage_3($bufferedImageArray[$index], $verticle, $horizontal);
        }
        }
        return $bufferedImageArray;
    }
}


JR.register('org::allbinary::media::image::MirrorImageUtil', org::allbinary::media::image::MirrorImageUtil);


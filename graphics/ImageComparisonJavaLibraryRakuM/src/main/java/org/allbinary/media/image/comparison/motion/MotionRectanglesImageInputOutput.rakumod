# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::io::ImageIOInterface;
my $jci_MotionRectanglesImageInputOutput;

class org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput is java::lang::Object does org::allbinary::media::image::io::ImageIOInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_NUMBER_OF_IMAGES is rw = 0;

    submethod TWEAK() { $jci_MotionRectanglesImageInputOutput or org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput.jclinit; }

    method jclinit() {
        return if $jci_MotionRectanglesImageInputOutput;
        $jci_MotionRectanglesImageInputOutput = True;
    }

    method initFields_MotionRectanglesImageInputOutput() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_NUMBER_OF_IMAGES = 1;
        self;
    }
    method jinit_MotionRectanglesImageInputOutput_0() {
        self.jinit_Object_0();
        self.initFields_MotionRectanglesImageInputOutput();
        self;
    }
    method save_1($frame is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $motionRectanglesResultsFrameCacheable = (JR.c('org::allbinary::media::image::comparison::motion::AllMotionRectanglesResultsCacheSingleton').getInstance_0()).get_1($frame);
        if ((($motionRectanglesResultsFrameCacheable).defined)) {
            my $motionRectangles = $motionRectanglesResultsFrameCacheable.getMotionRectangles_0();
            self.save_2($motionRectangles, $frame);
            $motionRectanglesResultsFrameCacheable = (JR.c('org::allbinary::media::image::comparison::motion::ConsolidatedMotionRectanglesResultsCacheSingleton').getInstance_0()).get_1($frame);
            $motionRectangles = $motionRectanglesResultsFrameCacheable.getMotionRectangles_0();
            self.save_2($motionRectangles, $frame);
            $motionRectanglesResultsFrameCacheable = (JR.c('org::allbinary::media::image::comparison::motion::ConstrainedMotionRectanglesResultsCacheSingleton').getInstance_0()).get_1($frame);
            $motionRectangles = $motionRectanglesResultsFrameCacheable.getMotionRectangles_0();
            self.save_2($motionRectangles, $frame);
        } else {
            $!jf_logUtil.putF_3((JR.s('No Motion Rectangle Results for Frame: ') ~ JR.str($frame)), self, $commonStrings.jf_SAVE);
        }
    }
    method save_2($motionRectangles is copy, $frame is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $filePathStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $filePathStringBuffer.append_1(JR.c('org::allbinary::input::automation::ImageOutputData').jsget_SAVE_PATH);
        $filePathStringBuffer.append_1(JR.c('org::allbinary::logic::java::number::LongUtil').fillIn_1($frame.toString_0()));
        $filePathStringBuffer.append_1('_');
        $filePathStringBuffer.append_1($motionRectangles.getName_0());
        my $filePathStringBuffer1 = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $filePathStringBuffer1.append_1($filePathStringBuffer.toString_0());
        $filePathStringBuffer1.append_1('_1');
        $filePathStringBuffer1.append_1(JR.c('org::allbinary::logic::visual::media::MediaDataFactory').getInstance_0().jf_JPG.getExtension_0());
        my $filePathStringBuffer2 = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $filePathStringBuffer2.append_1($filePathStringBuffer.toString_0());
        $filePathStringBuffer2.append_1('_2');
        $filePathStringBuffer2.append_1(JR.c('org::allbinary::logic::visual::media::MediaDataFactory').getInstance_0().jf_JPG.getExtension_0());
        my $filePathStringBuffer3 = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $filePathStringBuffer3.append_1($filePathStringBuffer.toString_0());
        $filePathStringBuffer3.append_1(JR.c('org::allbinary::logic::visual::media::MediaDataFactory').getInstance_0().jf_JPG.getExtension_0());
        $!jf_logUtil.putF_3((JR.s('Motion Image File Path 1: ') ~ JR.s($filePathStringBuffer1.toString_0())), self, $commonStrings.jf_SAVE);
        $!jf_logUtil.putF_3((JR.s('Motion Image File Path 2: ') ~ JR.s($filePathStringBuffer2.toString_0())), self, $commonStrings.jf_SAVE);
        $!jf_logUtil.putF_3((JR.s('Motion Image File Path 2: ') ~ JR.s($filePathStringBuffer3.toString_0())), self, $commonStrings.jf_SAVE);
        my $bufferedImageCacheables = JR.newArray($!jf_NUMBER_OF_IMAGES, Any);
        my $imageComparisonInfo = $motionRectangles.getImageComparisonResult_0();
        my $originalBufferedImage = $imageComparisonInfo.getBufferedImages_0()[0];
        my $bufferedImageInfo = JR.c('org::allbinary::media::image::cache::BufferedImageInfoFactory').getInstance_3($imageComparisonInfo.jf_imageWidth, $imageComparisonInfo.jf_imageHeight, $originalBufferedImage.getType_0());
        my $poolInterface = JR.c('org::allbinary::media::image::cache::BufferedImagePoolSingleton').getInstance_0();
        {
            my $index = 0;
            loop (; ($index < $!jf_NUMBER_OF_IMAGES); JR.inc('INT', $index, 1)) {
            $bufferedImageCacheables[$index] = $poolInterface.remove_1($bufferedImageInfo);
        }
        }
        $bufferedImageCacheables[0].getBufferedImage_0().setData_1($imageComparisonInfo.getBufferedImages_0()[1].getData_0());
        if (($!jf_NUMBER_OF_IMAGES > 1)) {
            $bufferedImageCacheables[1].getBufferedImage_0().setData_1($imageComparisonInfo.getBufferedImages_0()[1].getData_0());
        }
        my $bufferedImageGraphicsArray = Any;
        $bufferedImageGraphicsArray = JR.newArray($!jf_NUMBER_OF_IMAGES, Any);
        {
            my $index = 0;
            loop (; ($index < $!jf_NUMBER_OF_IMAGES); JR.inc('INT', $index, 1)) {
            $bufferedImageGraphicsArray[$index] = $bufferedImageCacheables[$index].getBufferedImage_0().getGraphics_0();
        }
        }
        my $rectangelList = $motionRectangles.getVector_0();
        my $size = $rectangelList.size_0();
        {
            my $index2 = 0;
            loop (; ($index2 < $size); JR.inc('INT', $index2, 1)) {
            my $motionRectangle = $rectangelList.get_1($index2);
            my $rectangle = $motionRectangle.getRectangle_0();
            {
                my $index = 0;
                loop (; ($index < $!jf_NUMBER_OF_IMAGES); JR.inc('INT', $index, 1)) {
                $bufferedImageGraphicsArray[$index].setColor_1(JR.c('org::allbinary::media::image::comparison::motion::Color').jsget_ORANGE);
                $bufferedImageGraphicsArray[$index].drawRect_4($rectangle.jf_x, $rectangle.jf_y, $rectangle.jf_width, $rectangle.jf_height);
            }
            }
        }
        }
        my $imagePersistanceUtil = JR.c('org::allbinary::media::image::ImagePersistanceUtil').getInstance_0();
        if (($!jf_NUMBER_OF_IMAGES > 1)) {
            $imagePersistanceUtil.saveWithImageIO_2($filePathStringBuffer1.toString_0(), $bufferedImageCacheables[1].getBufferedImage_0());
        }
        $imagePersistanceUtil.saveWithImageIO_2($filePathStringBuffer2.toString_0(), $bufferedImageCacheables[0].getBufferedImage_0());
        if (($!jf_NUMBER_OF_IMAGES > 2)) {
            $imagePersistanceUtil.saveWithImageIO_2($filePathStringBuffer3.toString_0(), $bufferedImageCacheables[2].getBufferedImage_0());
        }
    }
}


JR.register('org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput', org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput);


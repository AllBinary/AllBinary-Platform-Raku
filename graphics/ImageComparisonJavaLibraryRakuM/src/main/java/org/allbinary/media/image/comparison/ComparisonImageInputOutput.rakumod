# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::io::ImageIOInterface;
my $jci_ComparisonImageInputOutput;
my $jsf_ComparisonImageInputOutput__ROOT_NAME = '_Changed_';

class org::allbinary::media::image::comparison::ComparisonImageInputOutput is java::lang::Object does org::allbinary::media::image::io::ImageIOInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ComparisonImageInputOutput or org::allbinary::media::image::comparison::ComparisonImageInputOutput.jclinit; }

    method jclinit() {
        return if $jci_ComparisonImageInputOutput;
        $jci_ComparisonImageInputOutput = True;
    }
    method jsget_ROOT_NAME() is rw { $jci_ComparisonImageInputOutput or org::allbinary::media::image::comparison::ComparisonImageInputOutput.jclinit; $jsf_ComparisonImageInputOutput__ROOT_NAME }

    method initFields_ComparisonImageInputOutput() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ComparisonImageInputOutput_0() {
        self.jinit_Object_0();
        self.initFields_ComparisonImageInputOutput();
        self;
    }
    method save_1($frame is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        if (($frame > 0)) {
            my $imageComparisonResultFrameCacheable = (JR.c('org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton').getInstance_0()).get_1($frame);
            if ((($imageComparisonResultFrameCacheable).defined)) {
                my $imageComparisonResult = $imageComparisonResultFrameCacheable.getImageComparisonResult_0();
                self.save_2($imageComparisonResult, $imageComparisonResultFrameCacheable.getFrame_0());
            } else {
                $!jf_logUtil.putF_3((JR.s('Comparison Results Not Available for Output: ') ~ JR.str($frame)), self, $commonStrings.jf_SAVE);
            }
        } else {
            $!jf_logUtil.putF_3((JR.s('No Comparison Results: for first frame: ') ~ JR.str($frame)), self, $commonStrings.jf_SAVE);
        }
    }
    method save_2($imageComparisonResult is copy, $frame is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $filePathStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $filePathStringBuffer.append_1(JR.c('org::allbinary::input::automation::ImageOutputData').jsget_SAVE_PATH);
        $filePathStringBuffer.append_1(JR.c('org::allbinary::logic::java::number::LongUtil').fillIn_1($frame.toString_0()));
        $filePathStringBuffer.append_1($jsf_ComparisonImageInputOutput__ROOT_NAME);
        my $filePathStringBuffer1 = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $filePathStringBuffer1.append_1($filePathStringBuffer.toString_0());
        $filePathStringBuffer1.append_1('_1');
        $filePathStringBuffer1.append_1(JR.c('org::allbinary::logic::visual::media::MediaDataFactory').getInstance_0().jf_JPG.getExtension_0());
        my $filePath1 = $filePathStringBuffer1.toString_0();
        my $filePathStringBuffer2 = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $filePathStringBuffer2.append_1($filePathStringBuffer.toString_0());
        $filePathStringBuffer2.append_1('_2');
        $filePathStringBuffer2.append_1(JR.c('org::allbinary::logic::visual::media::MediaDataFactory').getInstance_0().jf_JPG.getExtension_0());
        my $filePath2 = $filePathStringBuffer2.toString_0();
        my $bufferedImageCacheables = JR.c('org::allbinary::media::image::comparison::ChangedPixelsUtil').generateBufferedImageChacheables_1($imageComparisonResult);
        $!jf_logUtil.putF_3((JR.s('Comparison Image File Path 1: ') ~ JR.s($filePath1)), self, $commonStrings.jf_SAVE);
        $!jf_logUtil.putF_3((JR.s('Comparison Image File Path 2: ') ~ JR.s($filePath2)), self, $commonStrings.jf_SAVE);
        my $bufferedImageArray = JR.newArray(2, Any);
        $bufferedImageArray[0] = $bufferedImageCacheables[0].getBufferedImage_0();
        $bufferedImageArray[1] = $bufferedImageCacheables[1].getBufferedImage_0();
        my $imagePersistanceUtil = JR.c('org::allbinary::media::image::ImagePersistanceUtil').getInstance_0();
        $imagePersistanceUtil.saveWithImageIO_2($filePath1, $bufferedImageArray[0]);
        $imagePersistanceUtil.saveWithImageIO_2($filePath2, $bufferedImageArray[1]);
    }
}


JR.register('org::allbinary::media::image::comparison::ComparisonImageInputOutput', org::allbinary::media::image::comparison::ComparisonImageInputOutput);


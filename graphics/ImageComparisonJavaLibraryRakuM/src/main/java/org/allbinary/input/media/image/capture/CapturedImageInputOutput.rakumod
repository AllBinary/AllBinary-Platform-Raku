# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::io::ImageIOInterface;
my $jci_CapturedImageInputOutput;

class org::allbinary::input::media::image::capture::CapturedImageInputOutput is java::lang::Object does org::allbinary::media::image::io::ImageIOInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CapturedImageInputOutput or org::allbinary::input::media::image::capture::CapturedImageInputOutput.jclinit; }

    method jclinit() {
        return if $jci_CapturedImageInputOutput;
        $jci_CapturedImageInputOutput = True;
    }

    method initFields_CapturedImageInputOutput() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_CapturedImageInputOutput_0() {
        self.jinit_Object_0();
        self.initFields_CapturedImageInputOutput();
        self;
    }
    method save_1($frame is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $capturedBufferedImageCacheable = ((JR.c('org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton').getInstance_0()).get_1($frame));
        $!jf_logUtil.putF_3(((JR.s('Saving: ') ~ JR.s($capturedBufferedImageCacheable.toString_0()))), self, $commonStrings.jf_SAVE);
        self.save_2($capturedBufferedImageCacheable.getBufferedImage_0(), $frame);
    }
    method save_2($bufferedImage is copy, $frame is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
        my $filePathStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $filePathStringBuffer.append_1(JR.c('org::allbinary::input::automation::ImageOutputData').jsget_SAVE_PATH);
        $filePathStringBuffer.append_1(JR.c('org::allbinary::logic::java::number::LongUtil').fillIn_1($frame.toString_0()));
        $filePathStringBuffer.append_1(JR.c('org::allbinary::logic::visual::media::MediaDataFactory').getInstance_0().jf_JPG.getExtension_0());
        my $filePath = $filePathStringBuffer.toString_0();
        $!jf_logUtil.putF_3(((JR.s((JR.s('Image File Path: ') ~ JR.s($filePath))) ~ JR.s($imageUtil.toString_1($bufferedImage)))), self, $commonStrings.jf_SAVE);
        my $imagePersistanceUtil = JR.c('org::allbinary::media::image::ImagePersistanceUtil').getInstance_0();
        $imagePersistanceUtil.saveWithImageIO_2($filePath, $bufferedImage);
    }
}


JR.register('org::allbinary::input::media::image::capture::CapturedImageInputOutput', org::allbinary::input::media::image::capture::CapturedImageInputOutput);


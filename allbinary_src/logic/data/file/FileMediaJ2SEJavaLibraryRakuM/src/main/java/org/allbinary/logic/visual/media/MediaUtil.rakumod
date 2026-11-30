# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
use v6.d;
need JR;
need java::lang::Object;
my $jci_MediaUtil;
my $jsf_MediaUtil__instance = Any;

class org::allbinary::logic::visual::media::MediaUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_MediaUtil or org::allbinary::logic::visual::media::MediaUtil.jclinit; }

    method jclinit() {
        return if $jci_MediaUtil;
        $jci_MediaUtil = True;
        $jsf_MediaUtil__instance = JR.c('org::allbinary::logic::visual::media::MediaUtil').new.jinit_MediaUtil_0();
    }
    method jsget_instance() is rw { $jci_MediaUtil or org::allbinary::logic::visual::media::MediaUtil.jclinit; $jsf_MediaUtil__instance }

    method initFields_MediaUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_MediaUtil or org::allbinary::logic::visual::media::MediaUtil.jclinit;
        return $jsf_MediaUtil__instance;
    }
    method jinit_MediaUtil_0() {
        self.jinit_Object_0();
        self.initFields_MediaUtil();
        self;
    }
    method saveImageFile_6($originalImageFile is copy, $newImageFileName is copy, $category is copy, $mediaData is copy, $newWidth is copy, $newHeight is copy) {
        if (((!($originalImageFile).defined) || (!$originalImageFile.isFile_0()))) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Original Image File Does Not Exist.'));
        }
        my $bufferedImage = JR.c('org::allbinary::logic::visual::media::ImageIOUtil').read_1($originalImageFile);
        if ((!($bufferedImage).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Unable to find ImageReader for this file.'));
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $hashMap = self.getImageBufferPropertyHashMap_1($bufferedImage);
            $!jf_logUtil.putF_3((JR.s('Image Properties: ') ~ JR.s($hashMap.toString_0())), self, 'saveImageFile()');
        }
        my $imageFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1((JR.s($category) ~ JR.s($newImageFileName)));
        $imageFile.createNewFile_0();
        my $imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
        my $newBufferedImage = $imageUtil.createBufferedImageForSave_3($bufferedImage, $newWidth, $newHeight);
        my $isWritten = JR.c('org::allbinary::logic::visual::media::ImageIOUtil').write_3($newBufferedImage, $mediaData.getName_0(), $imageFile);
        if ((!$isWritten)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Unable to write.'));
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Get Path: ');
            $stringBuffer.append_1($originalImageFile.getPath_0());
            $stringBuffer.append_1("\nNewImageFileName: ");
            $stringBuffer.append_1($newImageFileName);
            $stringBuffer.append_1("\nCategory: ");
            $stringBuffer.append_1($category);
            $stringBuffer.append_1("\nSave File Type: ");
            $stringBuffer.append_1($mediaData.getName_0());
            $stringBuffer.append_1("\nNew").append_1($commonLabels.jf_WIDTH_LABEL);
            $stringBuffer.appendint_1($newWidth);
            $stringBuffer.append_1("\nNew").append_1($commonLabels.jf_HEIGHT_LABEL);
            $stringBuffer.appendint_1($newHeight);
            $stringBuffer.append_1("\nFile Length: ");
            $stringBuffer.appendlong_1($originalImageFile.length_0());
            $stringBuffer.append_1("\nNew File Length: ");
            $stringBuffer.appendlong_1($imageFile.length_0());
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'saveImageFile()');
        }
    }
    method getImageBufferPropertyHashMap_1($bufferedImage is copy) {
        $jci_MediaUtil or org::allbinary::logic::visual::media::MediaUtil.jclinit;
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $propertyStringArray = $bufferedImage.getPropertyNames_0();
        if ((($propertyStringArray).defined)) {
            {
                my $index = 0;
                loop (; ($index < $propertyStringArray.elems); JR.inc('INT', $index, 1)) {
                my $propertyObject = $bufferedImage.getProperty_1($propertyStringArray[$index]);
                $hashMap.put_2($propertyStringArray[$index], $propertyObject.toString_0());
            }
            }
        }
        return $hashMap;
    }
}


JR.register('org::allbinary::logic::visual::media::MediaUtil', org::allbinary::logic::visual::media::MediaUtil);


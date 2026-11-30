# Generated Code Do Not Modify
# package views.admin.inventory
use v6.d;
need JR;
need java::lang::Object;
my $jci_InventoryUploadMediaUtil;

class views::admin::inventory::InventoryUploadMediaUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_mediaUtil is rw = Any;
    has $.jf_LARGEWIDTH is rw = 0;
    has $.jf_LARGEHEIGHT is rw = 0;
    has $.jf_MEDIUMWIDTH is rw = 0;
    has $.jf_MEDIUMHEIGHT is rw = 0;
    has $.jf_SMALLWIDTH is rw = 0;
    has $.jf_SMALLHEIGHT is rw = 0;
    has $.jf_SMALL is rw = Any;
    has $.jf_MEDIUM is rw = Any;
    has $.jf_LARGE is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_itemInterface is rw = Any;

    submethod TWEAK() { $jci_InventoryUploadMediaUtil or views::admin::inventory::InventoryUploadMediaUtil.jclinit; }

    method jclinit() {
        return if $jci_InventoryUploadMediaUtil;
        $jci_InventoryUploadMediaUtil = True;
    }

    method initFields_InventoryUploadMediaUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_mediaUtil = JR.c('org::allbinary::logic::visual::media::MediaUtil').getInstance_0();
        $!jf_LARGEWIDTH = 1024;
        $!jf_LARGEHEIGHT = 1024;
        $!jf_MEDIUMWIDTH = 256;
        $!jf_MEDIUMHEIGHT = 256;
        $!jf_SMALLWIDTH = 128;
        $!jf_SMALLHEIGHT = 128;
        $!jf_SMALL = 'Small';
        $!jf_MEDIUM = 'Medium';
        $!jf_LARGE = 'Large';
        self;
    }
    method jinit_InventoryUploadMediaUtil_2($storeFrontInterface is copy, $itemInterface is copy) {
        self.jinit_Object_0();
        self.initFields_InventoryUploadMediaUtil();
        $!jf_storeFrontInterface = $storeFrontInterface;
        $!jf_itemInterface = $itemInterface;
        self;
    }
    method saveFiles_3($byteArray is copy, $fileName is copy, $mediaData is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $!jf_logUtil.putF_3((JR.s('Start FileName: ') ~ JR.s($fileName)), self, 'saveFiles()');
        }
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($fileName)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Image File Name Was Null'));
        }
        my $fileUtil = JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
        $stringBuffer.append_1($!jf_storeFrontInterface.getCurrentHostNamePath_0());
        $stringBuffer.append_1($!jf_itemInterface.getCategory_0());
        my $fullPath = $stringBuffer.toString_0();
        my $imageDirectoryFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($fullPath);
        if ((!$imageDirectoryFile.isDirectory_0())) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Unable to save file to non existant directory'));
        }
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($fullPath);
        $stringBuffer.append_1($fileName);
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
        $stringBuffer.append_1($mediaData.getName_0());
        my $originalImageFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($stringBuffer.toString_0());
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $!jf_logUtil.putF_3((JR.s('Saving Original Image: ') ~ JR.str($originalImageFile)), self, 'saveFiles()');
        }
        $originalImageFile.createNewFile_0();
        $fileUtil.write_2(JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($byteArray), $originalImageFile);
        my $uploadMedia = JR.c('org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton').getInstance_0();
        my $isMediaSupported = ($uploadMedia.isWriterSupported_1($mediaData.getName_0()) || $uploadMedia.isReaderSupported_1($mediaData.getName_0()));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1('Is Image Type: ');
            $stringBuffer.append_1($mediaData.getName_0());
            $stringBuffer.append_1(' supported: ');
            $stringBuffer.appendboolean_1($isMediaSupported);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'saveFiles()');
        }
        my $defaultMediaData = JR.c('org::allbinary::logic::visual::media::MediaData').getDefault_0();
        self.setFileNames_1($fileName);
        if ($isMediaSupported) {
            my $isMediaResizable = $uploadMedia.isWriterMedia_2($mediaData.getName_0(), JR.c('org::allbinary::logic::visual::media::MediaTypeData').getInstance_0().jf_RESIZABLE_MEDIA);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1('Is ');
                $stringBuffer.append_1($mediaData.toString_0());
                $stringBuffer.append_1(' Image Resize Supported:');
                $stringBuffer.appendboolean_1($uploadMedia.isSupported_1($mediaData.getName_0()));
                $stringBuffer.append_1(' WriterMedia: ');
                $stringBuffer.appendboolean_1($isMediaResizable);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'saveFiles()');
            }
            if ($isMediaResizable) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
                    $!jf_logUtil.putF_3((JR.s('Saving Small Image: ') ~ JR.s($!jf_itemInterface.getSmallImage_0())), self, 'saveFiles()');
                }
                $!jf_mediaUtil.saveImageFile_6($originalImageFile, $!jf_itemInterface.getSmallImage_0(), $fullPath, $mediaData, $!jf_SMALLWIDTH, $!jf_SMALLHEIGHT);
                $!jf_mediaUtil.saveImageFile_6($originalImageFile, $!jf_itemInterface.getMediumImage_0(), $fullPath, $mediaData, $!jf_MEDIUMWIDTH, $!jf_MEDIUMHEIGHT);
                $!jf_mediaUtil.saveImageFile_6($originalImageFile, $!jf_itemInterface.getLargeImage_0(), $fullPath, $mediaData, $!jf_LARGEWIDTH, $!jf_LARGEHEIGHT);
            } else {
                my $isConvertable = $mediaData.isConvertableTo_1($defaultMediaData);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    $stringBuffer.append_1('Converting: ');
                    $stringBuffer.append_1($defaultMediaData.getName_0());
                    $stringBuffer.append_1(' into ');
                    $stringBuffer.append_1($mediaData.getName_0());
                    $stringBuffer.append_1(' if Convertable is it: ');
                    $stringBuffer.appendboolean_1($isConvertable);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'saveFiles()');
                }
                if ($isConvertable) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
                        $!jf_logUtil.putF_3((JR.s('Saving Small Image: ') ~ JR.s($!jf_itemInterface.getSmallImage_0())), self, 'saveFiles()');
                    }
                    $!jf_mediaUtil.saveImageFile_6($originalImageFile, $!jf_itemInterface.getSmallImage_0(), $fullPath, $defaultMediaData, $!jf_SMALLWIDTH, $!jf_SMALLHEIGHT);
                    $!jf_mediaUtil.saveImageFile_6($originalImageFile, $!jf_itemInterface.getMediumImage_0(), $fullPath, $defaultMediaData, $!jf_MEDIUMWIDTH, $!jf_MEDIUMHEIGHT);
                    $!jf_mediaUtil.saveImageFile_6($originalImageFile, $!jf_itemInterface.getLargeImage_0(), $fullPath, $defaultMediaData, $!jf_LARGEWIDTH, $!jf_LARGEHEIGHT);
                } else {
                    my $smallImageFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($!jf_itemInterface.getSmallImage_0());
                    $smallImageFile.createNewFile_0();
                    $fileUtil.write_2(JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($byteArray), $smallImageFile);
                    my $mediumImageFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($!jf_itemInterface.getMediumImage_0());
                    $smallImageFile.createNewFile_0();
                    $fileUtil.write_2(JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($byteArray), $mediumImageFile);
                    my $largeImageFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($!jf_itemInterface.getSmallImage_0());
                    $largeImageFile.createNewFile_0();
                    $fileUtil.write_2(JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($byteArray), $largeImageFile);
                }
            }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_END, self, 'saveFiles()');
        }
        return $!jf_itemInterface;
    }
    method setFileNames_1($fileName is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_itemInterface.getId_0());
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
        $stringBuffer.append_1(JR.c('org::allbinary::logic::visual::media::MediaData').getDefault_0().getName_0());
        my $END = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($fileName);
        $stringBuffer.append_1($!jf_SMALL);
        $stringBuffer.append_1($END);
        my $newImageFileName = $stringBuffer.toString_0();
        $!jf_itemInterface.setSmallImage_1($newImageFileName);
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($fileName);
        $stringBuffer.append_1($!jf_MEDIUM);
        $stringBuffer.append_1($END);
        $newImageFileName = $stringBuffer.toString_0();
        $!jf_itemInterface.setMediumImage_1($newImageFileName);
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($fileName);
        $stringBuffer.append_1($!jf_LARGE);
        $stringBuffer.append_1($END);
        $newImageFileName = $stringBuffer.toString_0();
        $!jf_itemInterface.setLargeImage_1($newImageFileName);
    }
}


JR.register('views::admin::inventory::InventoryUploadMediaUtil', views::admin::inventory::InventoryUploadMediaUtil);


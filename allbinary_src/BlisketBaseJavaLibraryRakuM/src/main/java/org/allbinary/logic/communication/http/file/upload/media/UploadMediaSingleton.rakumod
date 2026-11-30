# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload.media
use v6.d;
need JR;
need java::lang::Object;
my $jci_UploadMediaSingleton;
my $jsf_UploadMediaSingleton__uploadMedia = Any;

class org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_readerFileTypesHashMap is rw = Any;
    has $.jf_writerFileTypesHashMap is rw = Any;

    submethod TWEAK() { $jci_UploadMediaSingleton or org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton.jclinit; }

    method jclinit() {
        return if $jci_UploadMediaSingleton;
        $jci_UploadMediaSingleton = True;
    }
    method jsget_uploadMedia() is rw { $jci_UploadMediaSingleton or org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton.jclinit; $jsf_UploadMediaSingleton__uploadMedia }

    method initFields_UploadMediaSingleton() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_UploadMediaSingleton_0() {
        self.jinit_Object_0();
        self.initFields_UploadMediaSingleton();
        $!jf_readerFileTypesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $!jf_writerFileTypesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $hashMap = JR.c('org::allbinary::logic::visual::media::MediaData').toHashMap_0();
        my $set = $hashMap.keySet_0();
        my $mediaDataNameArray = $set.toArray_0();
        my $size = $mediaDataNameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $mediaDataName = $mediaDataNameArray[$index];
            my $mediaData = $hashMap.get_1($mediaDataName);
            $!jf_readerFileTypesHashMap.put_2($mediaData.getName_0(), $mediaData.getType_0());
        }
        }
        my $mediaIOUtil = JR.c('org::allbinary::logic::visual::media::MediaIOUtil').getInstance_0();
        my $RESIZABLE_MEDIA = JR.c('org::allbinary::logic::visual::media::MediaTypeData').getInstance_0().jf_RESIZABLE_MEDIA;
        my $readerFileTypes = $mediaIOUtil.getReaderFormatNames_0();
        {
            my $index = 0;
            loop (; ($index < $readerFileTypes.elems); JR.inc('INT', $index, 1)) {
            $!jf_readerFileTypesHashMap.put_2($readerFileTypes[$index], $RESIZABLE_MEDIA);
        }
        }
        my $writerFileTypes = $mediaIOUtil.getWriterFormatNames_0();
        {
            my $index = 0;
            loop (; ($index < $writerFileTypes.elems); JR.inc('INT', $index, 1)) {
            $!jf_writerFileTypesHashMap.put_2($writerFileTypes[$index], $RESIZABLE_MEDIA);
        }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Supported Media Readers: ');
            $stringBuffer.append_1($!jf_readerFileTypesHashMap.toString_0());
            $stringBuffer.append_1(' Writers: ');
            $stringBuffer.append_1($!jf_writerFileTypesHashMap.toString_0());
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method getInstance_0() {
        $jci_UploadMediaSingleton or org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton.jclinit;
        if ((!($jsf_UploadMediaSingleton__uploadMedia).defined)) {
            $jsf_UploadMediaSingleton__uploadMedia = JR.c('org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton').new.jinit_UploadMediaSingleton_0();
        }
        return $jsf_UploadMediaSingleton__uploadMedia;
    }
    method isReaderSupported_1($mediaFileType is copy) {
        return $!jf_readerFileTypesHashMap.containsKey_1($mediaFileType);
    }
    method isWriterSupported_1($mediaFileType is copy) {
        return $!jf_readerFileTypesHashMap.containsKey_1($mediaFileType);
    }
    method isSupported_1($mediaFileType is copy) {
        return (self.isReaderSupported_1($mediaFileType) && self.isWriterSupported_1($mediaFileType));
    }
    method isMedia_2($mediaFileType is copy, $aMediaType is copy) {
        return (self.isReaderMedia_2($mediaFileType, $aMediaType) && self.isWriterMedia_2($mediaFileType, $aMediaType));
    }
    method isReaderMedia_2($mediaFileType is copy, $aMediaType is copy) {
        return self.isMedia_3($mediaFileType, $aMediaType, $!jf_readerFileTypesHashMap);
    }
    method isWriterMedia_2($mediaFileType is copy, $aMediaType is copy) {
        return self.isMedia_3($mediaFileType, $aMediaType, $!jf_writerFileTypesHashMap);
    }
    method isMedia_3($mediaFileType is copy, $aMediaType is copy, $hashMap is copy) {
        if ($hashMap.containsKey_1($mediaFileType)) {
            my $mediaType = $hashMap.get_1($mediaFileType);
            if (($mediaType.compareTo_1($aMediaType) == 0)) {
                return True;
            } else {
                return False;
            }
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton', org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton);


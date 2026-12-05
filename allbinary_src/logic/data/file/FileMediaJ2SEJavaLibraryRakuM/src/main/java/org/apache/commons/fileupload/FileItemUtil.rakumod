# Generated Code Do Not Modify
# package org.apache.commons.fileupload
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileItemUtil;
my $jsf_FileItemUtil__instance = Any;

class org::apache::commons::fileupload::FileItemUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_DEFAULT_CHARSET is rw = Any;

    submethod TWEAK() { $jci_FileItemUtil or org::apache::commons::fileupload::FileItemUtil.jclinit; }

    method jclinit() {
        return if $jci_FileItemUtil;
        $jci_FileItemUtil = True;
        $jsf_FileItemUtil__instance = JR.c('org::apache::commons::fileupload::FileItemUtil').new.jinit_FileItemUtil_0();
    }
    method jsget_instance() is rw { $jci_FileItemUtil or org::apache::commons::fileupload::FileItemUtil.jclinit; $jsf_FileItemUtil__instance }

    method initFields_FileItemUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_DEFAULT_CHARSET = 'ISO-8859-1';
        self;
    }

    method jinit_FileItemUtil_0() {
        self.jinit_Object_0();
        self.initFields_FileItemUtil();
        self;
    }
    method getInstance_0() {
        $jci_FileItemUtil or org::apache::commons::fileupload::FileItemUtil.jclinit;
        return $jsf_FileItemUtil__instance;
    }
    multi method getString_1($byteArray is copy where { !.defined || $_ ~~ Positional }) {
        return JR.newString($byteArray, $!jf_DEFAULT_CHARSET);
    }
    multi method getString_1($fileItem is copy where { !.defined || JR.instanceOf($_, JR.c('org::apache::commons::fileupload::FileItemStream')) }) {
        return JR.newString(self.getBytes_1($fileItem), $!jf_DEFAULT_CHARSET);
    }
    method getBytes_1($fileItem is copy) {
        my $streamUtil = JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0();
        my $inputStream = Any;
        my $outputStream = Any;
        {
            LEAVE {
            $streamUtil.close_1($outputStream);
            $streamUtil.close_1($inputStream);; Nil; }
            $inputStream = $fileItem.openStream_0();
            $outputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            if ($fileItem.isFormField_0()) {
                $!jf_logUtil.putF_3((JR.s('FileItemStream FieldName: ') ~ JR.str($fileItem.getFieldName_0())), self, 'write()');
            } else {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Uploaded File FieldName: ');
                $stringBuffer.append_1($fileItem.getFieldName_0());
                $stringBuffer.append_1(' name = ');
                $stringBuffer.append_1($fileItem.getName_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'write()');
            }
            $outputStream = $streamUtil.get_3($inputStream, $outputStream, JR.newArray(16384, 0));
            return $outputStream.toByteArray_0();
        }
    }
    method write_2($fileItem is copy, $file is copy) {
        $fileItem.write_1(JR.c('org::allbinary::logic::io::file::AbFileNativeUtil').get_1($file));
    }
}


JR.register('org::apache::commons::fileupload::FileItemUtil', org::apache::commons::fileupload::FileItemUtil);


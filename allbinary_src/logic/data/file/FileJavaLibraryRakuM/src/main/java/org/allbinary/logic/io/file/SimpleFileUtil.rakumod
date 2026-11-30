# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_SimpleFileUtil;
my $jsf_SimpleFileUtil__instance = Any;

class org::allbinary::logic::io::file::SimpleFileUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_NULL_WRITER is rw = Any;
    has $.jf_NULL_READER is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_nullUtil is rw = Any;
    has $.jf_streamUtil is rw = Any;

    submethod TWEAK() { $jci_SimpleFileUtil or org::allbinary::logic::io::file::SimpleFileUtil.jclinit; }

    method jclinit() {
        return if $jci_SimpleFileUtil;
        $jci_SimpleFileUtil = True;
        $jsf_SimpleFileUtil__instance = JR.c('org::allbinary::logic::io::file::SimpleFileUtil').new.jinit_SimpleFileUtil_0();
    }
    method jsget_instance() is rw { $jci_SimpleFileUtil or org::allbinary::logic::io::file::SimpleFileUtil.jclinit; $jsf_SimpleFileUtil__instance }

    method initFields_SimpleFileUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_NULL_WRITER = JR.c('org::allbinary::logic::io::file::SimpleFileUtil').nullWriter_0();
        $!jf_NULL_READER = JR.c('org::allbinary::logic::io::file::SimpleFileUtil').nullReader_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_nullUtil = JR.c('org::allbinary::logic::NullUtil').getInstance_0();
        $!jf_streamUtil = JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0();
        self;
    }

    method jinit_SimpleFileUtil_0() {
        self.jinit_Object_0();
        self.initFields_SimpleFileUtil();
        self;
    }
    method getInstance_0() {
        $jci_SimpleFileUtil or org::allbinary::logic::io::file::SimpleFileUtil.jclinit;
        return $jsf_SimpleFileUtil__instance;
    }
    method nullOutputStream_0() {
        $jci_SimpleFileUtil or org::allbinary::logic::io::file::SimpleFileUtil.jclinit;
        return JR.c('org::allbinary::logic::io::NullOutputStream').jsget_NULL_OUTPUT_STREAM;
    }
    method nullWriter_0() {
        $jci_SimpleFileUtil or org::allbinary::logic::io::file::SimpleFileUtil.jclinit;
        return JR.c('org::allbinary::logic::io::NullWriter').jsget_NULL_WRITER;
    }
    method nullReader_0() {
        $jci_SimpleFileUtil or org::allbinary::logic::io::file::SimpleFileUtil.jclinit;
        return JR.c('org::allbinary::logic::io::NullReader').jsget_NULL_READER;
    }
    method loadFileAsList_3($inputStream is copy, $max is copy, $byteArray1 is copy) {
        return self.loadFileAsListReturnLine_4($inputStream, $max, $byteArray1, 0);
    }
    method loadFileAsListReturnLine_4($inputStream is copy, $max is copy, $byteArray1 is copy, $includeReturnLine is copy) {
        my $stringList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        if ((!($inputStream).defined)) {
            return $stringList;
        }
        my $byteArray = $!jf_nullUtil.jf_NULL_BYTE_ARRAY;
        {
            my $outputStream2 = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_1($max);
            $byteArray = $!jf_streamUtil.getByteArray_3($inputStream, $outputStream2, $byteArray1);
            $!jf_streamUtil.close_1($inputStream);
            CATCH { default {
                my $jcaughtN70668 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70668, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70668;
            $!jf_streamUtil.close_1($inputStream);
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_ADD, $e);
                } else {
                    JR.throw($jcaughtN70668);
                }
            } }
        }
        if ((!($byteArray).defined)) {
            return $stringList;
        }
        my $size = $byteArray.elems;
        my $index = 0;
        my $startIndex = 0;
        my $returnLine = 0;
        while (($index < $size)) {
            $startIndex = $index;
            while ((($index < JR.i32($size - 1)) && ($byteArray[$index] != JR.i8(10)))) {
                JR.inc('INT', $index, 1);
            }
            if (($includeReturnLine == 0)) {
                if ((($index > 0) && ($byteArray[JR.i32($index - 1)] == JR.i8(13)))) {
                    $returnLine = 1;
                } else {
                    $returnLine = 0;
                }
            }
            my $s = JR.newString($byteArray, $startIndex, (JR.i32(JR.i32(JR.i32($index + $includeReturnLine) - $returnLine) - $startIndex)));
            $stringList.add_1($s);
            JR.inc('INT', $index, 1);
        }
        return $stringList;
    }
    method createStringFromArrayOfStrings_1($stringArray is copy) {
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $size = $stringArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $stringMaker.append_1($stringArray[$index]);
        }
        }
        return $stringMaker.toString_0();
    }
}


JR.register('org::allbinary::logic::io::file::SimpleFileUtil', org::allbinary::logic::io::file::SimpleFileUtil);


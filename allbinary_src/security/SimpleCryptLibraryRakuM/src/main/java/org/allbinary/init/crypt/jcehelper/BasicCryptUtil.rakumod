# Generated Code Do Not Modify
# package org.allbinary.init.crypt.jcehelper
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicCryptUtil;
my $jsf_BasicCryptUtil__instance = Any;

class org::allbinary::init::crypt::jcehelper::BasicCryptUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_tsUtil is rw = Any;
    has $.jf_XML_START is rw = Any;

    submethod TWEAK() { $jci_BasicCryptUtil or org::allbinary::init::crypt::jcehelper::BasicCryptUtil.jclinit; }

    method jclinit() {
        return if $jci_BasicCryptUtil;
        $jci_BasicCryptUtil = True;
        $jsf_BasicCryptUtil__instance = JR.c('org::allbinary::init::crypt::jcehelper::BasicCryptUtil').new.jinit_BasicCryptUtil_0();
    }
    method jsget_instance() is rw { $jci_BasicCryptUtil or org::allbinary::init::crypt::jcehelper::BasicCryptUtil.jclinit; $jsf_BasicCryptUtil__instance }

    method initFields_BasicCryptUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_XML_START = '<?xml';
        self;
    }

    method jinit_BasicCryptUtil_0() {
        self.jinit_Object_0();
        self.initFields_BasicCryptUtil();
        self;
    }
    method getInstance_0() {
        $jci_BasicCryptUtil or org::allbinary::init::crypt::jcehelper::BasicCryptUtil.jclinit;
        return $jsf_BasicCryptUtil__instance;
    }
    method getDecryptedInputStream_2($inputStream is copy, $cryptInterface is copy) {
        my $buffer = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
        my $ch = 0;
        while (True) {
            $ch = $inputStream.read_0();
            if (($ch == JR.i32(-1))) {
                last;
            }
            $buffer.write_1($ch);
        }
        my $decrypted = $cryptInterface.decrypt_1($buffer.toByteArray_0());
        my $decryptedString = JR.newString($decrypted);
        my $index = $decryptedString.indexOf_1($!jf_XML_START);
        if (($index > 0)) {
            $decryptedString = $decryptedString.substring_1($index);
        }
        return JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($!jf_tsUtil.getByteArray_1($decryptedString));
    }
}


JR.register('org::allbinary::init::crypt::jcehelper::BasicCryptUtil', org::allbinary::init::crypt::jcehelper::BasicCryptUtil);


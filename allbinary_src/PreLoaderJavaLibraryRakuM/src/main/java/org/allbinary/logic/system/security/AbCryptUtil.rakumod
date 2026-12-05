# Generated Code Do Not Modify
# package org.allbinary.logic.system.security
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbCryptUtil;
my $jsf_AbCryptUtil__instance = Any;

class org::allbinary::logic::system::security::AbCryptUtil is java::lang::Object {
    has $.jf_streamUtil is rw = Any;

    submethod TWEAK() { $jci_AbCryptUtil or org::allbinary::logic::system::security::AbCryptUtil.jclinit; }

    method jclinit() {
        return if $jci_AbCryptUtil;
        $jci_AbCryptUtil = True;
        $jsf_AbCryptUtil__instance = JR.c('org::allbinary::logic::system::security::AbCryptUtil').new.jinit_AbCryptUtil_0();
    }
    method jsget_instance() is rw { $jci_AbCryptUtil or org::allbinary::logic::system::security::AbCryptUtil.jclinit; $jsf_AbCryptUtil__instance }

    method initFields_AbCryptUtil() {
        $!jf_streamUtil = JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_AbCryptUtil or org::allbinary::logic::system::security::AbCryptUtil.jclinit;
        return $jsf_AbCryptUtil__instance;
    }
    method jinit_AbCryptUtil_0() {
        self.jinit_Object_0();
        self.initFields_AbCryptUtil();
        self;
    }
    method decrypt_2($inputStream is copy, $key is copy) {
        my $outputStream = Any;
        {
            LEAVE {
            $!jf_streamUtil.close_1($outputStream);
            $!jf_streamUtil.close_1($inputStream);; Nil; }
            $outputStream = $!jf_streamUtil.get_3($inputStream, JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0(), JR.newArray(16384, 0));
            my $abCrypt = JR.c('org::allbinary::logic::system::security::crypt::jcehelper::AbCrypt').new.jinit_AbCrypt_1(JR.c('org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory').getInstance_0().jf_DESEDE);
            $abCrypt.init_1($key);
            return $abCrypt.decrypt_1($outputStream.toByteArray_0());
        }
    }
}


JR.register('org::allbinary::logic::system::security::AbCryptUtil', org::allbinary::logic::system::security::AbCryptUtil);


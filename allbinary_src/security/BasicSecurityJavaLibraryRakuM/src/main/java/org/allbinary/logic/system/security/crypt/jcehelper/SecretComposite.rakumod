# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite;
my $jci_SecretComposite;

class org::allbinary::logic::system::security::crypt::jcehelper::SecretComposite is org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite {
    has $.jf_byteUtil is rw = Any;
    has $.jf_cipher is rw = Any;
    has $.jf_secretKey is rw = Any;
    has $.jf_key is rw = Any;

    submethod TWEAK() { $jci_SecretComposite or org::allbinary::logic::system::security::crypt::jcehelper::SecretComposite.jclinit; }

    method jclinit() {
        return if $jci_SecretComposite;
        $jci_SecretComposite = True;
        org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite.jclinit;
    }

    method initFields_SecretComposite() {
        $!jf_byteUtil = JR.c('org::allbinary::logic::java::byteutil::ByteUtil').getInstance_0();
        self;
    }
    method jinit_SecretComposite_3($secretKey is copy, $cipher is copy, $key is copy) {
        self.jinit_BaseSecretComposite_0();
        self.initFields_SecretComposite();
        $!jf_secretKey = $secretKey;
        $!jf_cipher = $cipher;
        $!jf_key = $key;
        self;
    }
    method encrypt_1($array is copy) {
        $array = self.mutilate_1($array);
        $!jf_cipher.init_2(JR.c('javax::crypto::Cipher').jsget_ENCRYPT_MODE, $!jf_secretKey);
        return $!jf_cipher.doFinal_1($array);
    }
    method decrypt_1($array is copy) {
        $!jf_cipher.init_2(JR.c('javax::crypto::Cipher').jsget_DECRYPT_MODE, $!jf_secretKey);
        return self.mutilate_1($!jf_cipher.doFinal_1($array));
    }
    method mutilate_1($array is copy) {
        {
            my $index = 0;
            loop (; ($index < $!jf_key.elems); JR.inc('INT', $index, 1)) {
            my $value = $!jf_key[$index];
            if ((($value < 8) && ($value > 0))) {
                $array = $!jf_byteUtil.xorByte_2($array, $value);
            }
        }
        }
        return $array;
    }
}


JR.register('org::allbinary::logic::system::security::crypt::jcehelper::SecretComposite', org::allbinary::logic::system::security::crypt::jcehelper::SecretComposite);


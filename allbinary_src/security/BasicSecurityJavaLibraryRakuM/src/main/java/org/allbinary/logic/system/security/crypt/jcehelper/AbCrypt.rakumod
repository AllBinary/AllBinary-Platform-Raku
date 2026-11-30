# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::init::crypt::jcehelper::CryptInterface;
my $jci_AbCrypt;

class org::allbinary::logic::system::security::crypt::jcehelper::AbCrypt is java::lang::Object does org::allbinary::init::crypt::jcehelper::CryptInterface {
    has $.jf_tsUtil is rw = Any;
    has $.jf_secretComposite is rw = Any;
    has $.jf_algorithm is rw = Any;

    submethod TWEAK() { $jci_AbCrypt or org::allbinary::logic::system::security::crypt::jcehelper::AbCrypt.jclinit; }

    method jclinit() {
        return if $jci_AbCrypt;
        $jci_AbCrypt = True;
    }

    method initFields_AbCrypt() {
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_secretComposite = JR.c('org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite').jsget_NULL_SECRET_COMPOSITE;
        self;
    }
    method jinit_AbCrypt_1($algorithm is copy) {
        self.jinit_Object_0();
        self.initFields_AbCrypt();
        $!jf_algorithm = $algorithm;
        self;
    }
    method init_1($keyAsString is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            {
                JR.c('java::security::Security').addProvider_1(JR.c('org::bouncycastle::jce::provider::BouncyCastleProvider').new.jinit_BouncyCastleProvider_0());
                CATCH { default {
                    my $jcaughtN67520 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN67520, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN67520;
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_INIT, $e);
                    } else {
                        JR.throw($jcaughtN67520);
                    }
                } }
            }
            my $key = $!jf_tsUtil.getByteArray_1($keyAsString);
            my $keySpec = JR.c('org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory').getInstance_0().getInstance_2($!jf_algorithm, $key);
            my $keyFactory = JR.c('javax::crypto::SecretKeyFactory').getInstance_1($!jf_algorithm);
            my $secretKey = $keyFactory.generateSecret_1($keySpec);
            my $cipher = JR.c('javax::crypto::Cipher').getInstance_1($!jf_algorithm);
            $!jf_secretComposite = JR.c('org::allbinary::logic::system::security::crypt::jcehelper::SecretComposite').new.jinit_SecretComposite_3($secretKey, $cipher, $key);
            CATCH { default {
                my $jcaughtN67512 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67512, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67512;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('init Failed', self, $commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN67512);
                }
            } }
        }
    }
    method encrypt_1($array is copy) {
        {
            return $!jf_secretComposite.encrypt_1($array);
            CATCH { default {
                my $jcaughtN68204 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68204, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68204;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('Encrypt Failed', self, 'encrypt', $e);
            return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_BYTE_ARRAY;
                } else {
                    JR.throw($jcaughtN68204);
                }
            } }
        }
    }
    method decrypt_1($array is copy) {
        {
            return $!jf_secretComposite.decrypt_1($array);
            CATCH { default {
                my $jcaughtN68428 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68428, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68428;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('decrypt Failed', self, 'decrypt', $e);
            return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_BYTE_ARRAY;
                } else {
                    JR.throw($jcaughtN68428);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::crypt::jcehelper::AbCrypt', org::allbinary::logic::system::security::crypt::jcehelper::AbCrypt);


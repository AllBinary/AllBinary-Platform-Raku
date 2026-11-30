# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::init::crypt::jcehelper::CryptInterface;
my $jci_AbBasicCrypt;

class org::allbinary::logic::system::security::crypt::jcehelper::AbBasicCrypt is java::lang::Object does org::allbinary::init::crypt::jcehelper::CryptInterface {
    has $.jf_cipher is rw = Any;
    has $.jf_secretKey is rw = Any;
    has $.jf_algorithm is rw = Any;
    has $.jf_key is rw = Any;

    submethod TWEAK() { $jci_AbBasicCrypt or org::allbinary::logic::system::security::crypt::jcehelper::AbBasicCrypt.jclinit; }

    method jclinit() {
        return if $jci_AbBasicCrypt;
        $jci_AbBasicCrypt = True;
    }

    method initFields_AbBasicCrypt() {
        self;
    }
    method jinit_AbBasicCrypt_2($algorithm is copy, $key is copy) {
        self.jinit_Object_0();
        self.initFields_AbBasicCrypt();
        {
            $!jf_algorithm = $algorithm;
            $!jf_key = $key.getBytes_0();
            self.init_0();
            CATCH { default {
                my $jcaughtN66768 = JR.caught($_);
                if (JR.instanceOf($jcaughtN66768, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN66768;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, self, 'AbCrypt(alg,key)', $e);
                } else {
                    JR.throw($jcaughtN66768);
                }
            } }
        }
        self;
    }
    method init_0() {
        {
            my $sunJce = JR.c('com::sun::crypto::provider::SunJCE').new.jinit_SunJCE_0();
            JR.c('java::security::Security').addProvider_1($sunJce);
            my $keySpec = JR.c('org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory').getInstance_0().getInstance_2($!jf_algorithm, $!jf_key);
            my $keyFactory = JR.c('javax::crypto::SecretKeyFactory').getInstance_1($!jf_algorithm);
            $!jf_secretKey = $keyFactory.generateSecret_1($keySpec);
            $!jf_cipher = JR.c('javax::crypto::Cipher').getInstance_1($!jf_algorithm);
            CATCH { default {
                my $jcaughtN67056 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67056, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67056;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('init Failed', self, $commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN67056);
                }
            } }
        }
    }
    method encrypt_1($array is copy) {
        {
            $!jf_cipher.init_2(JR.c('javax::crypto::Cipher').jsget_ENCRYPT_MODE, $!jf_secretKey);
            my $ivArray = $!jf_secretKey.getEncoded_0();
            my $encrypted = $!jf_cipher.doFinal_1($array);
            my $result = JR.newArray(JR.i32($ivArray.elems + $encrypted.elems), 0);
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('ivArray Length: ') ~ JR.str($ivArray.elems)), self, 'encrypt');
            {
                my $index = 0;
                loop (; ($index < $ivArray.elems); JR.inc('INT', $index, 1)) {
                $result[$index] = $ivArray[$index];
            }
            }
            {
                my $index = 0;
                loop (; ($index < $encrypted.elems); JR.inc('INT', $index, 1)) {
                $result[JR.i32($index + $ivArray.elems)] = $encrypted[$index];
            }
            }
            return $result;
            CATCH { default {
                my $jcaughtN67531 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67531, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67531;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('Encrypt Failed', self, 'encrypt', $e);
            return Any;
                } else {
                    JR.throw($jcaughtN67531);
                }
            } }
        }
    }
    method decrypt_1($array is copy) {
        {
            $!jf_cipher.init_2(JR.c('javax::crypto::Cipher').jsget_DECRYPT_MODE, $!jf_secretKey);
            my $ivArray = JR.newArray(8, 0);
            {
                my $index = 0;
                loop (; ($index < 8); JR.inc('INT', $index, 1)) {
                $ivArray[$index] = $array[$index];
            }
            }
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('ivArray Length: ') ~ JR.str($ivArray.elems)), self, 'encrypt');
            my $result = JR.newArray(JR.i32($array.elems - $ivArray.elems), 0);
            {
                my $index = $ivArray.elems;
                loop (; ($index < $array.elems); JR.inc('INT', $index, 1)) {
                $result[JR.i32($index - $ivArray.elems)] = $array[$index];
            }
            }
            my $decrypted = $!jf_cipher.doFinal_1($result);
            return $result;
            CATCH { default {
                my $jcaughtN68275 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68275, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68275;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('decrypt Failed', self, 'decrypt', $e);
            return Any;
                } else {
                    JR.throw($jcaughtN68275);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::crypt::jcehelper::AbBasicCrypt', org::allbinary::logic::system::security::crypt::jcehelper::AbBasicCrypt);


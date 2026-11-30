# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::init::crypt::jcehelper::CryptInterface;
my $jci_BasicCrypt;

class org::allbinary::logic::system::security::crypt::jcehelper::BasicCrypt is java::lang::Object does org::allbinary::init::crypt::jcehelper::CryptInterface {
    has $.jf_byteUtil is rw = Any;
    has $.jf_key is rw = Any;

    submethod TWEAK() { $jci_BasicCrypt or org::allbinary::logic::system::security::crypt::jcehelper::BasicCrypt.jclinit; }

    method jclinit() {
        return if $jci_BasicCrypt;
        $jci_BasicCrypt = True;
    }

    method initFields_BasicCrypt() {
        $!jf_byteUtil = JR.c('org::allbinary::logic::java::byteutil::ByteUtil').getInstance_0();
        self;
    }
    method jinit_BasicCrypt_1($keyAsString is copy) {
        self.jinit_Object_0();
        self.initFields_BasicCrypt();
        my $key = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_BYTE_ARRAY;
        {
            $key = JR.c('org::allbinary::TsUtil').getInstance_0().getByteArray_1($keyAsString);
            CATCH { default {
                my $jcaughtN67033 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67033, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67033;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, self, 'AbCrypt(alg,key)', $e);
                } else {
                    JR.throw($jcaughtN67033);
                }
            } }
        }
        $!jf_key = $key;
        self;
    }
    method encrypt_1($array is copy) {
        {
            return self.mutilate_1($array);
            CATCH { default {
                my $jcaughtN67305 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67305, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67305;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('Encrypt Failed', self, 'encrypt', $e);
            return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_BYTE_ARRAY;
                } else {
                    JR.throw($jcaughtN67305);
                }
            } }
        }
    }
    method decrypt_1($array is copy) {
        {
            return self.mutilate_1($array);
            CATCH { default {
                my $jcaughtN67521 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67521, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67521;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('decrypt Failed', self, 'decrypt', $e);
            return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_BYTE_ARRAY;
                } else {
                    JR.throw($jcaughtN67521);
                }
            } }
        }
    }
    method mutilate_1($array is copy) {
        my $value = 0;
        {
            my $index = 0;
            loop (; ($index < $!jf_key.elems); JR.inc('INT', $index, 1)) {
            $value = $!jf_key[$index];
            $array = $!jf_byteUtil.xor_2($array, $value);
        }
        }
        return $array;
    }
}


JR.register('org::allbinary::logic::system::security::crypt::jcehelper::BasicCrypt', org::allbinary::logic::system::security::crypt::jcehelper::BasicCrypt);


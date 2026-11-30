# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt
use v6.d;
need JR;
need java::lang::Object;
my $jci_WeakCrypt;
my $jsf_WeakCrypt__keys = Any;
my $jsf_WeakCrypt__KEYMAX = 0;

class org::allbinary::logic::system::security::crypt::WeakCrypt is java::lang::Object {
    has $.jf_tsUtil is rw = Any;
    has $.jf_abCrypt is rw = Any;

    submethod TWEAK() { $jci_WeakCrypt or org::allbinary::logic::system::security::crypt::WeakCrypt.jclinit; }

    method jclinit() {
        return if $jci_WeakCrypt;
        $jci_WeakCrypt = True;
        $jsf_WeakCrypt__keys = ['qwres6qewrupoi1132790jfahleavi89398', '143uk32lngf8675gt1tv9214uvt924ut9u9', '12kvjlvlkv11445v12951v512v9m51295v1', 'gampipoiupg4g43y5u238tu2485u20u0932', 'a93u5uu02s2d2g3259u4395u409u093u9vu', 'nlkxzj90je3mln9l8l89qjf0j3v50j23r9j', '2lk5fn5j23nr8f0233vq35n23jn58vhy843', '9q24334m598t092tkn2iv0982456n425j9g', '5m9uvmt9436243m5v34g09d43i52ki35g99', 'n123lr1iubiu2br32lv32rbu23b32ub2rlb', 'va0u0iovji2ojpvj2oij22poiu4ov2uv28v', 'bkk80gn2v9uc902340ut209pcup0u09utc9', 'mn32m32neee23c42fn32nf3mf2n3fn2m3fm', 'zcxpozo3423voizupovsijevnv3n33o33n3', 'v0345324thv93h03893893vh893v8h3vhzz', 'v8na898v8wyef9ty39yv98yaw39yeeyf8ye', '45zd36d34jg09434hfshp8uj9sy8s7cyr78', 'b098yy0908vdvh983b2lb327980a76s5e5e', 'v90y9v9p8y3r98pagsdgsagyr6y3985yhfh', 'vblkzhhzp8yvzi8u4t9856456zy3rv8a388', 'da7696023rgf28dssfa98asd879hg32hewe', 'afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf', '4gijvqo8vq984hv984hj5j3511h832hf833',];
        $jsf_WeakCrypt__KEYMAX = $jsf_WeakCrypt__keys.elems;
    }
    method jsget_keys() is rw { $jci_WeakCrypt or org::allbinary::logic::system::security::crypt::WeakCrypt.jclinit; $jsf_WeakCrypt__keys }
    method jsget_KEYMAX() is rw { $jci_WeakCrypt or org::allbinary::logic::system::security::crypt::WeakCrypt.jclinit; $jsf_WeakCrypt__KEYMAX }

    method initFields_WeakCrypt() {
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_abCrypt = JR.c('org::allbinary::logic::system::security::crypt::jcehelper::AbCrypt').new.jinit_AbCrypt_1(JR.c('org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory').getInstance_0().jf_DES);
        self;
    }
    method jinit_WeakCrypt_1($key is copy) {
        self.jinit_Object_0();
        self.initFields_WeakCrypt();
        {
            $!jf_abCrypt.init_1($jsf_WeakCrypt__keys[$key]);
            CATCH { default {
                my $jcaughtN67343 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67343, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67343;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, self, 'SuperCrypt(key)', $e);
                } else {
                    JR.throw($jcaughtN67343);
                }
            } }
        }
        self;
    }
    method encrypt_1($value is copy) {
        {
            my $crypted = $!jf_abCrypt.encrypt_1($!jf_tsUtil.getByteArray_1($value));
            return JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').encode_1($crypted);
            CATCH { default {
                my $jcaughtN67589 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67589, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67589;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('Encrypt Failed', self, 'encrypt', $e);
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
                } else {
                    JR.throw($jcaughtN67589);
                }
            } }
        }
    }
    method decrypt_1($value is copy) {
        {
            my $decrypted = $!jf_abCrypt.decrypt_1(JR.c('org::allbinary::logic::system::security::crypt::DatabaseEncoder').decode_1($value));
            return JR.newString($decrypted);
            CATCH { default {
                my $jcaughtN67881 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67881, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67881;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4('decrypt Failed', self, 'decrypt', $e);
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
                } else {
                    JR.throw($jcaughtN67881);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::crypt::WeakCrypt', org::allbinary::logic::system::security::crypt::WeakCrypt);


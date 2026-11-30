# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper
use v6.d;
need JR;
need java::lang::Object;
my $jci_KeySpecFactory;
my $jsf_KeySpecFactory__instance = Any;

class org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory is java::lang::Object {
    has $.jf_DES is rw = Any;
    has $.jf_DESEDE is rw = Any;
    has $.jf_BLOWFISH is rw = Any;

    submethod TWEAK() { $jci_KeySpecFactory or org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory.jclinit; }

    method jclinit() {
        return if $jci_KeySpecFactory;
        $jci_KeySpecFactory = True;
        $jsf_KeySpecFactory__instance = JR.c('org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory').new.jinit_KeySpecFactory_0();
    }
    method jsget_instance() is rw { $jci_KeySpecFactory or org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory.jclinit; $jsf_KeySpecFactory__instance }

    method initFields_KeySpecFactory() {
        $!jf_DES = 'DES';
        $!jf_DESEDE = 'DESede';
        $!jf_BLOWFISH = 'Blowfish';
        self;
    }
    method getInstance_0() {
        $jci_KeySpecFactory or org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory.jclinit;
        return $jsf_KeySpecFactory__instance;
    }
    method jinit_KeySpecFactory_0() {
        self.jinit_Object_0();
        self.initFields_KeySpecFactory();
        self;
    }
    method getInstance_2($algorithm is copy, $keyData is copy) {
        {
            my $tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
            if (($tsUtil.compareTo_2($algorithm, $!jf_DES) == 0)) {
                return JR.c('javax::crypto::spec::DESKeySpec').new.jinit_DESKeySpec_1($keyData);
            } elsif (($tsUtil.compareTo_2($algorithm, $!jf_DESEDE) == 0)) {
                return JR.c('javax::crypto::spec::DESedeKeySpec').new.jinit_DESedeKeySpec_1($keyData);
            } else {
                JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
            }
            CATCH { default {
                my $jcaughtN66861 = JR.caught($_);
                if (JR.instanceOf($jcaughtN66861, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN66861;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                } else {
                    JR.throw($jcaughtN66861);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory', org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory);


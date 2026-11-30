# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.crypt.jcehelper
use v6.d;
need JR;
need java::lang::Object;
my $jci_BaseSecretComposite;
my $jsf_BaseSecretComposite__NULL_SECRET_COMPOSITE = Any;

class org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite is java::lang::Object {

    submethod TWEAK() { $jci_BaseSecretComposite or org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite.jclinit; }

    method jclinit() {
        return if $jci_BaseSecretComposite;
        $jci_BaseSecretComposite = True;
        $jsf_BaseSecretComposite__NULL_SECRET_COMPOSITE = JR.c('org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite').new.jinit_BaseSecretComposite_0();
    }
    method jsget_NULL_SECRET_COMPOSITE() is rw { $jci_BaseSecretComposite or org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite.jclinit; $jsf_BaseSecretComposite__NULL_SECRET_COMPOSITE }

    method initFields_BaseSecretComposite() {
        self;
    }

    method jinit_BaseSecretComposite_0() {
        self.jinit_Object_0();
        self.initFields_BaseSecretComposite();
        self;
    }
    method encrypt_1($array is copy) {
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_BYTE_ARRAY;
    }
    method decrypt_1($array is copy) {
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_BYTE_ARRAY;
    }
}


JR.register('org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite', org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite);


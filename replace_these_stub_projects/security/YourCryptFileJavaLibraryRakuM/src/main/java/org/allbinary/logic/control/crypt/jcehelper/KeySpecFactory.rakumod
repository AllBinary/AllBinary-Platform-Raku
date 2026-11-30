# Generated Code Do Not Modify
# package org.allbinary.logic.control.crypt.jcehelper
use v6.d;
need JR;
need java::lang::Object;
my $jci_KeySpecFactory;
my $jsf_KeySpecFactory__DES = 'DES';
my $jsf_KeySpecFactory__DESEDE = 'DESede';

class org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory is java::lang::Object {

    submethod TWEAK() { $jci_KeySpecFactory or org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory.jclinit; }

    method jclinit() {
        return if $jci_KeySpecFactory;
        $jci_KeySpecFactory = True;
    }
    method jsget_DES() is rw { $jci_KeySpecFactory or org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory.jclinit; $jsf_KeySpecFactory__DES }
    method jsget_DESEDE() is rw { $jci_KeySpecFactory or org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory.jclinit; $jsf_KeySpecFactory__DESEDE }

    method initFields_KeySpecFactory() {
        self;
    }
    method jinit_KeySpecFactory_0() {
        self.jinit_Object_0();
        self.initFields_KeySpecFactory();
        self;
    }
    method getInstance_2($algorithm is copy, $keyData is copy) {
        $jci_KeySpecFactory or org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory.jclinit;
        return Any;
    }
}


JR.register('org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory', org::allbinary::logic::control::crypt::jcehelper::KeySpecFactory);


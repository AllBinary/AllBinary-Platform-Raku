# Generated Code Do Not Modify
# package org.bouncycastle.jce.provider
use v6.d;
need JR;
need java::lang::Object;
need java::security::Provider;
my $jci_BouncyCastleProvider;
my $jsf_BouncyCastleProvider__info = 'BouncyCastle Security Provider v1.41';
my $jsf_BouncyCastleProvider__PROVIDER_NAME = 'BC';

class org::bouncycastle::jce::provider::BouncyCastleProvider is java::security::Provider {

    submethod TWEAK() { $jci_BouncyCastleProvider or org::bouncycastle::jce::provider::BouncyCastleProvider.jclinit; }

    method jclinit() {
        return if $jci_BouncyCastleProvider;
        $jci_BouncyCastleProvider = True;
        java::security::Provider.jclinit;
    }
    method jsget_info() is rw { $jci_BouncyCastleProvider or org::bouncycastle::jce::provider::BouncyCastleProvider.jclinit; $jsf_BouncyCastleProvider__info }
    method jsget_PROVIDER_NAME() is rw { $jci_BouncyCastleProvider or org::bouncycastle::jce::provider::BouncyCastleProvider.jclinit; $jsf_BouncyCastleProvider__PROVIDER_NAME }

    method initFields_BouncyCastleProvider() {
        self;
    }
    method jinit_BouncyCastleProvider_0() {
        self.jinit_Provider_3($jsf_BouncyCastleProvider__PROVIDER_NAME, 1.41e0, $jsf_BouncyCastleProvider__info);
        self.initFields_BouncyCastleProvider();
        self;
    }
    method setParameter_2($parameterName is copy, $parameter is copy) {
    }
}


JR.register('org::bouncycastle::jce::provider::BouncyCastleProvider', org::bouncycastle::jce::provider::BouncyCastleProvider);


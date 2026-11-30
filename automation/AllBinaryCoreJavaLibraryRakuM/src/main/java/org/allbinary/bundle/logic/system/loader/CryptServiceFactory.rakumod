# Generated Code Do Not Modify
# package org.allbinary.bundle.logic.system.loader
use v6.d;
need JR;
need java::lang::Object;
need org::osgi::framework::ServiceFactory;
my $jci_CryptServiceFactory;

class org::allbinary::bundle::logic::system::loader::CryptServiceFactory is java::lang::Object does org::osgi::framework::ServiceFactory {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_cryptService is rw = Any;

    submethod TWEAK() { $jci_CryptServiceFactory or org::allbinary::bundle::logic::system::loader::CryptServiceFactory.jclinit; }

    method jclinit() {
        return if $jci_CryptServiceFactory;
        $jci_CryptServiceFactory = True;
    }

    method initFields_CryptServiceFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_cryptService = JR.c('org::allbinary::bundle::logic::system::loader::CryptService').new.jinit_CryptService_0();
        self;
    }
    method jinit_CryptServiceFactory_0() {
        self.jinit_Object_0();
        self.initFields_CryptServiceFactory();
        self;
    }
    method getService_2($bundle is copy, $registration is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getService');
        return $!jf_cryptService;
    }
    method ungetService_3($bundle is copy, $registration is copy, $service is copy) {
    }
}


JR.register('org::allbinary::bundle::logic::system::loader::CryptServiceFactory', org::allbinary::bundle::logic::system::loader::CryptServiceFactory);


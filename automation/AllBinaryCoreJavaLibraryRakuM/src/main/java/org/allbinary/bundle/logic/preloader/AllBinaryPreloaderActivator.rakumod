# Generated Code Do Not Modify
# package org.allbinary.bundle.logic.preloader
use v6.d;
need JR;
need java::lang::Object;
need org::osgi::framework::BundleActivator;
my $jci_AllBinaryPreloaderActivator;
my $jsf_AllBinaryPreloaderActivator__context = Any;
my $jsf_AllBinaryPreloaderActivator__CRYPT_REGISTRY_NAME = 'bundle.abcs.logic.system.loader.CryptService';

class org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator is java::lang::Object does org::osgi::framework::BundleActivator {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_AllBinaryPreloaderActivator or org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryPreloaderActivator;
        $jci_AllBinaryPreloaderActivator = True;
    }
    method jsget_context() is rw { $jci_AllBinaryPreloaderActivator or org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator.jclinit; $jsf_AllBinaryPreloaderActivator__context }
    method jsget_CRYPT_REGISTRY_NAME() is rw { $jci_AllBinaryPreloaderActivator or org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator.jclinit; $jsf_AllBinaryPreloaderActivator__CRYPT_REGISTRY_NAME }

    method initFields_AllBinaryPreloaderActivator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_AllBinaryPreloaderActivator_0() {
        self.jinit_Object_0();
        self.initFields_AllBinaryPreloaderActivator();
        self;
    }
    method getBundleContext_0() {
        $jci_AllBinaryPreloaderActivator or org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator.jclinit;
        return $jsf_AllBinaryPreloaderActivator__context;
    }
    method start_1($context is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'start');
            $jsf_AllBinaryPreloaderActivator__context = $context;
            self.registerAsService_0();
            CATCH { default {
                my $jcaughtN69276 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69276, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69276;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'start', $e);
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69276);
                }
            } }
        }
    }
    method registerAsService_0() {
        my $properties = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        my $serviceRegistration = $jsf_AllBinaryPreloaderActivator__context.registerService_3($jsf_AllBinaryPreloaderActivator__CRYPT_REGISTRY_NAME, JR.c('org::allbinary::bundle::logic::system::loader::CryptServiceFactory').new.jinit_CryptServiceFactory_0(), $properties);
        my $serviceReference = $serviceRegistration.getReference_0();
        $serviceReference = $jsf_AllBinaryPreloaderActivator__context.getServiceReference_1($jsf_AllBinaryPreloaderActivator__CRYPT_REGISTRY_NAME);
        if ((!($serviceReference).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Such Service Reference'));
        }
    }
    method stop_1($context is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'stop');
    }
}


JR.register('org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator', org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator);


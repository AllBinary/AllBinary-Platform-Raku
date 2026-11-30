# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::context::configuration::ContextConfigurationInterface;
my $jci_ContextConfiguration;

class org::allbinary::business::context::configuration::ContextConfiguration is java::lang::Object does org::allbinary::business::context::configuration::ContextConfigurationInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_emailServerConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_ContextConfiguration or org::allbinary::business::context::configuration::ContextConfiguration.jclinit; }

    method jclinit() {
        return if $jci_ContextConfiguration;
        $jci_ContextConfiguration = True;
    }

    method initFields_ContextConfiguration() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ContextConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_ContextConfiguration();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'ContextConfiguration');
        self.setEmailServerConfigurationInterface_1(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration').new.jinit_EmailServerConfiguration_0());
        self;
    }
    method jinit_ContextConfiguration_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_ContextConfiguration();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'ContextConfiguration(HashMap)');
        self.setEmailServerConfigurationInterface_1(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration').new.jinit_EmailServerConfiguration_1($hashMap));
        self;
    }
    method getEmailServerConfigurationInterface_0() {
        return $!jf_emailServerConfigurationInterface;
    }
    method setEmailServerConfigurationInterface_1($emailServerConfigurationInterface is copy) {
        $!jf_emailServerConfigurationInterface = $emailServerConfigurationInterface;
    }
}


JR.register('org::allbinary::business::context::configuration::ContextConfiguration', org::allbinary::business::context::configuration::ContextConfiguration);


# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.server
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface;
my $jci_EmailServerConfiguration;

class org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration is java::lang::Object does org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_accountName is rw = Any;
    has $.jf_password is rw = Any;
    has $.jf_smtpServer is rw = Any;

    submethod TWEAK() { $jci_EmailServerConfiguration or org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration.jclinit; }

    method jclinit() {
        return if $jci_EmailServerConfiguration;
        $jci_EmailServerConfiguration = True;
    }

    method initFields_EmailServerConfiguration() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EmailServerConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_EmailServerConfiguration();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_START, self, $commonStrings.jf_CONSTRUCTOR);
        }
        self.setSmtpServer_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self;
    }
    method jinit_EmailServerConfiguration_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_EmailServerConfiguration();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_START, self, 'EmailServerConfiguration(HashMap)');
        }
        self.setAccountName_1($hashMap.get_1(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_ACCOUNT));
        self.setPassword_1($hashMap.get_1(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_PASSWORD));
        self.setSmtpServer_1($hashMap.get_1(JR.c('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData').jsget_SERVER));
        self.log_0();
        self;
    }
    method jinit_EmailServerConfiguration_3($account is copy, $password is copy, $server is copy) {
        self.jinit_Object_0();
        self.initFields_EmailServerConfiguration();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_START, self, 'EmailServerConfiguration(HashMap)');
        }
        self.setAccountName_1($account);
        self.setPassword_1($password);
        self.setSmtpServer_1($server);
        self.log_0();
        self;
    }
    method setSmtpServer_1($value is copy) {
        $!jf_smtpServer = $value;
    }
    method getSmtpServer_0() {
        return $!jf_smtpServer;
    }
    method getAccountName_0() {
        return $!jf_accountName;
    }
    method setAccountName_1($accountName is copy) {
        $!jf_accountName = $accountName;
    }
    method getPassword_0() {
        return $!jf_password;
    }
    method setPassword_1($password is copy) {
        $!jf_password = $password;
    }
    method log_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3(self.toString_0(), self, 'EmailServerConfiguration');
        }
    }
    method toString_0() {
        return (JR.s((JR.s((JR.s((JR.s((JR.s((JR.s("Email Server Configuration:\n") ~ JR.s("Smtp Server: \n"))) ~ JR.str(self.getSmtpServer_0()))) ~ JR.s("\nAccount Name: "))) ~ JR.str(self.getAccountName_0()))) ~ JR.s("\nPassword: "))) ~ JR.str(self.getPassword_0()));
    }
}


JR.register('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration', org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration);


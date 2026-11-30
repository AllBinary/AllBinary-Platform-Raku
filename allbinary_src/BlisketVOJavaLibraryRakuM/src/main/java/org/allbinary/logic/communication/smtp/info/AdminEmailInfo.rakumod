# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::smtp::info::BasicEmailInfo;
my $jci_AdminEmailInfo;

class org::allbinary::logic::communication::smtp::info::AdminEmailInfo is org::allbinary::logic::communication::smtp::info::BasicEmailInfo {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AdminEmailInfo or org::allbinary::logic::communication::smtp::info::AdminEmailInfo.jclinit; }

    method jclinit() {
        return if $jci_AdminEmailInfo;
        $jci_AdminEmailInfo = True;
        org::allbinary::logic::communication::smtp::info::BasicEmailInfo.jclinit;
    }

    method initFields_AdminEmailInfo() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AdminEmailInfo_2($subject is copy, $textBody is copy) {
        self.jinit_BasicEmailInfo_2($subject, $textBody);
        self.initFields_AdminEmailInfo();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_START, self, $commonStrings.jf_CONSTRUCTOR);
        }
        self.init_0();
        self;
    }
    method init_0() {
        my $adminConfigurationInterface = JR.c('org::allbinary::business::user::modules::admin::configuration::AdminConfiguration').new.jinit_AdminConfiguration_0();
        my $contextConfigurationInterface = $adminConfigurationInterface.getContextConfigurationInterface_0();
        my $emailServerConfigurationInterface = $contextConfigurationInterface.getEmailServerConfigurationInterface_0();
        self.setEmailServerConfigurationInterface_1($emailServerConfigurationInterface);
    }
}


JR.register('org::allbinary::logic::communication::smtp::info::AdminEmailInfo', org::allbinary::logic::communication::smtp::info::AdminEmailInfo);


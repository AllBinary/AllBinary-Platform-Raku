# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::smtp::info::BasicEmailInfo;
my $jci_StoreEmailInfo;

class org::allbinary::logic::communication::smtp::info::StoreEmailInfo is org::allbinary::logic::communication::smtp::info::BasicEmailInfo {
    has $.jf_logUtil is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;

    submethod TWEAK() { $jci_StoreEmailInfo or org::allbinary::logic::communication::smtp::info::StoreEmailInfo.jclinit; }

    method jclinit() {
        return if $jci_StoreEmailInfo;
        $jci_StoreEmailInfo = True;
        org::allbinary::logic::communication::smtp::info::BasicEmailInfo.jclinit;
    }

    method initFields_StoreEmailInfo() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreEmailInfo_3($storeFrontInterface is copy, $subject is copy, $textBody is copy) {
        self.jinit_BasicEmailInfo_2($subject, $textBody);
        self.initFields_StoreEmailInfo();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_START, self, $commonStrings.jf_CONSTRUCTOR);
        }
        $!jf_storeFrontInterface = $storeFrontInterface;
        self.init_0();
        self;
    }
    method init_0() {
        my $contextConfigurationInterface = $!jf_storeFrontInterface.getContextConfigurationInterface_0();
        my $emailServerConfigurationInterface = $contextConfigurationInterface.getEmailServerConfigurationInterface_0();
        self.setEmailServerConfigurationInterface_1($emailServerConfigurationInterface);
    }
}


JR.register('org::allbinary::logic::communication::smtp::info::StoreEmailInfo', org::allbinary::logic::communication::smtp::info::StoreEmailInfo);


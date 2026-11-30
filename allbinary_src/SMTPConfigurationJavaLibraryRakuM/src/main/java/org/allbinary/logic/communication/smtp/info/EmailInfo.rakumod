# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_EmailInfo;

class org::allbinary::logic::communication::smtp::info::EmailInfo is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicEmailInfo is rw = Any;
    has $.jf_htmlAttachment is rw = Any;
    has $.jf_contentBase is rw = Any;

    submethod TWEAK() { $jci_EmailInfo or org::allbinary::logic::communication::smtp::info::EmailInfo.jclinit; }

    method jclinit() {
        return if $jci_EmailInfo;
        $jci_EmailInfo = True;
    }

    method initFields_EmailInfo() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EmailInfo_1($basicEmailInfo is copy) {
        self.jinit_Object_0();
        self.initFields_EmailInfo();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_START, self, $commonStrings.jf_CONSTRUCTOR);
        }
        self.init_3($basicEmailInfo, Any, Any);
        self;
    }
    method jinit_EmailInfo_3($basicEmailInfo is copy, $htmlAttachment is copy, $contentBase is copy) {
        self.jinit_Object_0();
        self.initFields_EmailInfo();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_START, self, $commonStrings.jf_CONSTRUCTOR);
        }
        self.init_3($basicEmailInfo, Any, Any);
        self;
    }
    method init_3($basicEmailInfo is copy, $htmlAttachment is copy, $contentBase is copy) {
        $!jf_basicEmailInfo = $basicEmailInfo;
        $!jf_htmlAttachment = $htmlAttachment;
        $!jf_contentBase = $contentBase;
    }
    method getBasicEmailInfo_0() {
        return $!jf_basicEmailInfo;
    }
    method getHtmlAttachment_0() {
        return $!jf_htmlAttachment;
    }
    method getContentBase_0() {
        return $!jf_contentBase;
    }
    method toString_0() {
        return (JR.s("Email Info: \n ") ~ JR.s(self.getBasicEmailInfo_0().toString_0()));
    }
}


JR.register('org::allbinary::logic::communication::smtp::info::EmailInfo', org::allbinary::logic::communication::smtp::info::EmailInfo);


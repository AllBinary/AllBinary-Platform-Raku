# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicEmailInfo;

class org::allbinary::logic::communication::smtp::info::BasicEmailInfo is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_subject is rw = Any;
    has $.jf_textBody is rw = Any;
    has $.jf_emailServerConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_BasicEmailInfo or org::allbinary::logic::communication::smtp::info::BasicEmailInfo.jclinit; }

    method jclinit() {
        return if $jci_BasicEmailInfo;
        $jci_BasicEmailInfo = True;
    }

    method initFields_BasicEmailInfo() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicEmailInfo_2($subject is copy, $textBody is copy) {
        self.jinit_Object_0();
        self.initFields_BasicEmailInfo();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_START, self, $commonStrings.jf_CONSTRUCTOR);
        }
        $!jf_subject = $subject;
        $!jf_textBody = $textBody;
        self;
    }
    method getSubject_0() {
        return $!jf_subject;
    }
    method getTextBody_0() {
        return $!jf_textBody;
    }
    method getEmailServerConfigurationInterface_0() {
        return $!jf_emailServerConfigurationInterface;
    }
    method setEmailServerConfigurationInterface_1($emailServerConfigurationInterface is copy) {
        $!jf_emailServerConfigurationInterface = $emailServerConfigurationInterface;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.getEmailServerConfigurationInterface_0().toString_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        $stringBuffer.append_1("Subject: \n");
        $stringBuffer.append_1(self.getSubject_0());
        $stringBuffer.append_1("\nText Body: \n");
        $stringBuffer.append_1(self.getTextBody_0());
        return $stringBuffer.toString_0();
    }
    method init_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::logic::communication::smtp::info::BasicEmailInfo', org::allbinary::logic::communication::smtp::info::BasicEmailInfo);


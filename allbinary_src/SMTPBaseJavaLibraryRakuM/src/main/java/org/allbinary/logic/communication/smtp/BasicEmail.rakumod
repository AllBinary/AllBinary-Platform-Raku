# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::smtp::EmailInterface;
my $jci_BasicEmail;

class org::allbinary::logic::communication::smtp::BasicEmail is java::lang::Object does org::allbinary::logic::communication::smtp::EmailInterface {
    has $.jf_email is rw = Any;

    submethod TWEAK() { $jci_BasicEmail or org::allbinary::logic::communication::smtp::BasicEmail.jclinit; }

    method jclinit() {
        return if $jci_BasicEmail;
        $jci_BasicEmail = True;
    }

    method initFields_BasicEmail() {
        self;
    }
    method jinit_BasicEmail_2($emailInfo is copy, $to is copy) {
        self.jinit_Object_0();
        self.initFields_BasicEmail();
        my $basicEmailInfo = $emailInfo.getBasicEmailInfo_0();
        $!jf_email = JR.c('org::allbinary::logic::communication::smtp::AbEmail').new.jinit_AbEmail_7($basicEmailInfo.getEmailServerConfigurationInterface_0().getSmtpServer_0(), $basicEmailInfo.getEmailServerConfigurationInterface_0().getAccountName_0(), $to, $basicEmailInfo.getSubject_0(), $basicEmailInfo.getTextBody_0(), $emailInfo.getHtmlAttachment_0(), $emailInfo.getContentBase_0());
        self;
    }
    method getEmail_0() {
        return $!jf_email.getEmail_0();
    }
    method getMimeMessage_0() {
        return $!jf_email.getMimeMessage_0();
    }
    method getDebugInfo_0() {
        return $!jf_email.getDebugInfo_0();
    }
    method log_0() {
        return $!jf_email.log_0();
    }
    method toHashMap_0() {
        return $!jf_email.toHashMap_0();
    }
    method toXmlNode_1($document is copy) {
        return $!jf_email.toXmlNode_1($document);
    }
    method toXmlDoc_0() {
        return $!jf_email.toXmlDoc_0();
    }
}


JR.register('org::allbinary::logic::communication::smtp::BasicEmail', org::allbinary::logic::communication::smtp::BasicEmail);


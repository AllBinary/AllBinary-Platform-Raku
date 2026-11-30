# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::smtp::EmailInterface;
my $jci_AbEmail;

class org::allbinary::logic::communication::smtp::AbEmail is java::lang::Object does org::allbinary::logic::communication::smtp::EmailInterface {
    has $.jf_email is rw = Any;

    submethod TWEAK() { $jci_AbEmail or org::allbinary::logic::communication::smtp::AbEmail.jclinit; }

    method jclinit() {
        return if $jci_AbEmail;
        $jci_AbEmail = True;
    }

    method initFields_AbEmail() {
        self;
    }
    method jinit_AbEmail_7($server is copy, $from is copy, $to is copy, $subject is copy, $textBody is copy, $htmlAttachment is copy, $contentBase is copy) {
        self.jinit_Object_0();
        self.initFields_AbEmail();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
            $!jf_email = JR.c('org::allbinary::logic::communication::smtp::Email').new.jinit_Email_8($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase, True);
        } else {
            $!jf_email = JR.c('org::allbinary::logic::communication::smtp::Email').new.jinit_Email_7($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase);
        }
        self;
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
    method getEmail_0() {
        return $!jf_email;
    }
    method toXmlDoc_0() {
        return $!jf_email.toXmlDoc_0();
    }
}


JR.register('org::allbinary::logic::communication::smtp::AbEmail', org::allbinary::logic::communication::smtp::AbEmail);


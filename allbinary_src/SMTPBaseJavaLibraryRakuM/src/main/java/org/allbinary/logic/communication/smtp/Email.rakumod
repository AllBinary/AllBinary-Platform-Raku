# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::smtp::EmailInterface;
my $jci_Email;
my $jsf_Email__DEBUG = 'mail.debug';
my $jsf_Email__SMTP_HOST = 'mail.smtp.host';
my $jsf_Email__SMTP_PORT = 'mail.smtp.port';
my $jsf_Email__SMTP_USER = 'mail.smtp.user';
my $jsf_Email__SMTP_RETURN_ADDRESS = 'mail.from';
my $jsf_Email__SMTP_LOCAL_HOST = 'mail.smtp.localhost';

class org::allbinary::logic::communication::smtp::Email is java::lang::Object does org::allbinary::logic::communication::smtp::EmailInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_msg is rw = Any;
    has $.jf_properties is rw = Any;
    has $.jf_bs is rw = Any;
    has $.jf_isDebug is rw = False;

    submethod TWEAK() { $jci_Email or org::allbinary::logic::communication::smtp::Email.jclinit; }

    method jclinit() {
        return if $jci_Email;
        $jci_Email = True;
    }
    method jsget_DEBUG() is rw { $jci_Email or org::allbinary::logic::communication::smtp::Email.jclinit; $jsf_Email__DEBUG }
    method jsget_SMTP_HOST() is rw { $jci_Email or org::allbinary::logic::communication::smtp::Email.jclinit; $jsf_Email__SMTP_HOST }
    method jsget_SMTP_PORT() is rw { $jci_Email or org::allbinary::logic::communication::smtp::Email.jclinit; $jsf_Email__SMTP_PORT }
    method jsget_SMTP_USER() is rw { $jci_Email or org::allbinary::logic::communication::smtp::Email.jclinit; $jsf_Email__SMTP_USER }
    method jsget_SMTP_RETURN_ADDRESS() is rw { $jci_Email or org::allbinary::logic::communication::smtp::Email.jclinit; $jsf_Email__SMTP_RETURN_ADDRESS }
    method jsget_SMTP_LOCAL_HOST() is rw { $jci_Email or org::allbinary::logic::communication::smtp::Email.jclinit; $jsf_Email__SMTP_LOCAL_HOST }

    method initFields_Email() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_Email_7($from is copy, $to is copy, $subject is copy, $server is copy, $textBody is copy, $htmlAttachment is copy, $contentBase is copy) {
        self.jinit_Object_0();
        self.initFields_Email();
        $!jf_isDebug = False;
        self.init_7($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase);
        self;
    }
    method jinit_Email_8($from is copy, $to is copy, $subject is copy, $server is copy, $textBody is copy, $htmlAttachment is copy, $contentBase is copy, $isDebug is copy) {
        self.jinit_Object_0();
        self.initFields_Email();
        $!jf_isDebug = $isDebug;
        self.init_7($from, $to, $subject, $server, $textBody, $htmlAttachment, $contentBase);
        self;
    }
    method init_7($from is copy, $to is copy, $subject is copy, $server is copy, $textBody is copy, $htmlAttachment is copy, $contentBase is copy) {
        {
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            my $mimeBodyParts = JR.newArray(((!$stringValidationUtil.isEmpty_1($htmlAttachment)) ?? 2 !! 1), Any);
            $mimeBodyParts[0] = JR.c('javax::mail::internet::MimeBodyPart').new.jinit_MimeBodyPart_0();
            $mimeBodyParts[0].setText_1($textBody);
            if ((!$stringValidationUtil.isEmpty_1($htmlAttachment))) {
                my $internetHeaders = JR.c('javax::mail::internet::InternetHeaders').new.jinit_InternetHeaders_0();
                $internetHeaders.addHeader_2('Content-Type', 'text/html');
                if ((!$stringValidationUtil.isEmpty_1($contentBase))) {
                    $internetHeaders.addHeader_2('Content-Base', $contentBase);
                }
                $mimeBodyParts[1] = JR.c('javax::mail::internet::MimeBodyPart').new.jinit_MimeBodyPart_2($internetHeaders, $htmlAttachment.getBytes_0());
            }
            self.init_8($server, Any, [JR.c('javax::mail::internet::InternetAddress').new.jinit_InternetAddress_1($from),], [JR.c('javax::mail::internet::InternetAddress').new.jinit_InternetAddress_1($to),], Any, Any, $subject, $mimeBodyParts);
            CATCH { default {
                my $jcaughtN73847 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73847, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73847;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'emailConstructor', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN73847);
                }
            } }
        }
    }
    method init_8($server is copy, $authenticator is copy, $addresses_from is copy, $addresses_to is copy, $addresses_cc is copy, $addresses_bcc is copy, $subject is copy, $mimeBodyParts is copy) {
        $!jf_properties = JR.c('java::util::Properties').new.jinit_Properties_0();
        $!jf_properties.put_2($jsf_Email__SMTP_HOST, $server);
        {
            my $hostName = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($hostName)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
                    $!jf_logUtil.putF_3('Unable to get HostName so using fake', self, 'init()');
                }
                $!jf_properties.put_2($jsf_Email__SMTP_LOCAL_HOST, 'FakeHostName');
            }
            CATCH { default {
                my $jcaughtN74972 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74972, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74972;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
                $!jf_logUtil.put_4('Continuing on Exception: Unable to get HostName', self, 'init()', $e);
            }
            $!jf_properties.put_2($jsf_Email__SMTP_LOCAL_HOST, 'FakeHostName');
                } else {
                    JR.throw($jcaughtN74972);
                }
            } }
        }
        if ($!jf_isDebug) {
            $!jf_properties.put_2($jsf_Email__DEBUG, 'true');
        }
        my $session = JR.c('javax::mail::Session').getInstance_2($!jf_properties, $authenticator);
        if ($!jf_isDebug) {
            $session.setDebug_1(True);
            $!jf_bs = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            my $printStream = JR.c('java::io::PrintStream').new.jinit_PrintStream_1($!jf_bs);
            $session.setDebugOut_1($printStream);
        }
        $!jf_msg = JR.c('javax::mail::internet::MimeMessage').new.jinit_MimeMessage_1($session);
        $!jf_msg.addFrom_1($addresses_from);
        $!jf_msg.setRecipients_2(JR.c('javax::mail::Message_jstatics').jsget_RecipientType.jf_TO, $addresses_to);
        $!jf_msg.setRecipients_2(JR.c('javax::mail::Message_jstatics').jsget_RecipientType.jf_CC, $addresses_cc);
        $!jf_msg.setRecipients_2(JR.c('javax::mail::Message_jstatics').jsget_RecipientType.jf_BCC, $addresses_bcc);
        $!jf_msg.setSubject_1($subject);
        my $mimeMultipart = JR.c('javax::mail::internet::MimeMultipart').new.jinit_MimeMultipart_0();
        {
            my $i = 0;
            loop (; ($i < $mimeBodyParts.elems); JR.inc('INT', $i, 1)) {
            $mimeMultipart.addBodyPart_1($mimeBodyParts[$i]);
        }
        }
        $!jf_msg.setContent_1($mimeMultipart);
    }
    method getMimeMessage_0() {
        return $!jf_msg;
    }
    method getDebugInfo_0() {
        if ($!jf_isDebug) {
            return (JR.s('More Logging Before This To Standard Out: ') ~ JR.str(JR.newString($!jf_bs.toString_0())));
        } else {
            return 'Debugging Is Off';
        }
    }
    method log_0() {
        return (JR.s("\nHashMap: ") ~ JR.s(self.toHashMap_0().toString_0()));
    }
    method toHashMap_0() {
        {
            my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::EmailData').jsget_SERVER, $!jf_properties.get_1($jsf_Email__SMTP_HOST));
            my $addresses = $!jf_msg.getFrom_0();
            if ((($addresses).defined)) {
                {
                    my $index = 0;
                    loop (; ($index < $addresses.elems); JR.inc('INT', $index, 1)) {
                    $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::EmailData').jsget_FROM, $addresses[$index].toString_0());
                }
                }
            }
            $addresses = $!jf_msg.getRecipients_1(JR.c('javax::mail::Message_jstatics').jsget_RecipientType.jf_TO);
            if ((($addresses).defined)) {
                {
                    my $index = 0;
                    loop (; ($index < $addresses.elems); JR.inc('INT', $index, 1)) {
                    $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::EmailData').jsget_TO, $addresses[$index].toString_0());
                }
                }
            }
            $addresses = $!jf_msg.getRecipients_1(JR.c('javax::mail::Message_jstatics').jsget_RecipientType.jf_CC);
            if ((($addresses).defined)) {
                {
                    my $index = 0;
                    loop (; ($index < $addresses.elems); JR.inc('INT', $index, 1)) {
                    $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::EmailData').jsget_CC, $addresses[$index].toString_0());
                }
                }
            }
            $addresses = $!jf_msg.getRecipients_1(JR.c('javax::mail::Message_jstatics').jsget_RecipientType.jf_BCC);
            if ((($addresses).defined)) {
                {
                    my $index = 0;
                    loop (; ($index < $addresses.elems); JR.inc('INT', $index, 1)) {
                    $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::EmailData').jsget_BCC, $addresses[$index].toString_0());
                }
                }
            }
            $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::EmailData').jsget_SUBJECT, $!jf_msg.getSubject_0());
            my $mimeMultipart = $!jf_msg.getContent_0();
            if ((($mimeMultipart).defined)) {
                {
                    my $index = 0;
                    loop (; ($index < $mimeMultipart.getCount_0()); JR.inc('INT', $index, 1)) {
                    my $content = $mimeMultipart.getBodyPart_1($index).getContent_0();
                    $hashMap.put_2(JR.c('org::allbinary::logic::communication::smtp::EmailData').jsget_CONTENT, $content);
                }
                }
            }
            return $hashMap;
            CATCH { default {
                my $jcaughtN76630 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76630, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76630;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'toHashMap()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN76630);
                }
            } }
        }
    }
    method toXmlNode_1($document is copy) {
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::communication::smtp::EmailData').jsget_NAME, self.toHashMap_0());
        return $node;
    }
    method toXmlDoc_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED));
    }
}


JR.register('org::allbinary::logic::communication::smtp::Email', org::allbinary::logic::communication::smtp::Email);


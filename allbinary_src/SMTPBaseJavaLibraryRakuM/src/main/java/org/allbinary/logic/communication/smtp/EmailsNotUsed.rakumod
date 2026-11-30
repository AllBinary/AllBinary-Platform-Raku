# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_EmailsNotUsed;

class org::allbinary::logic::communication::smtp::EmailsNotUsed is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_emailInfoVector is rw = Any;

    submethod TWEAK() { $jci_EmailsNotUsed or org::allbinary::logic::communication::smtp::EmailsNotUsed.jclinit; }

    method jclinit() {
        return if $jci_EmailsNotUsed;
        $jci_EmailsNotUsed = True;
    }

    method initFields_EmailsNotUsed() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_EmailsNotUsed_0() {
        self.jinit_Object_0();
        self.initFields_EmailsNotUsed();
        $!jf_emailInfoVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENT)) {
                $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'toXmlNode');
            }
            my $node = $document.createElement_1(JR.c('org::allbinary::logic::communication::smtp::EmailData').jsget_NAME);
            my $size = $!jf_emailInfoVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $email = $!jf_emailInfoVector.get_1($index);
                my $emailNode = $email.toXmlNode_1($document);
                if ((($emailNode).defined)) {
                    $node.appendChild_1($emailNode);
                }
            }
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENT)) {
                $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, 'toXmlNode()');
            }
            return $node;
            CATCH { default {
                my $jcaughtN70532 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70532, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70532;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'toXmlNode()', $e);
            }
            my $error = 'Error Processing Order.  Please contact us if error persists.<p/>';
            return JR.c('org::allbinary::data::tree::dom::BasicErrorNodeUtil').get_2($document, $error);
                } else {
                    JR.throw($jcaughtN70532);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::smtp::EmailsNotUsed', org::allbinary::logic::communication::smtp::EmailsNotUsed);


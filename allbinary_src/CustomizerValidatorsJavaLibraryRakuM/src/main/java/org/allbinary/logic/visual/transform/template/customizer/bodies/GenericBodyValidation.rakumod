# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.bodies
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_GenericBodyValidation;

class org::allbinary::logic::visual::transform::template::customizer::bodies::GenericBodyValidation is org::allbinary::logic::control::validate::Validation does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_body is rw = Any;

    submethod TWEAK() { $jci_GenericBodyValidation or org::allbinary::logic::visual::transform::template::customizer::bodies::GenericBodyValidation.jclinit; }

    method jclinit() {
        return if $jci_GenericBodyValidation;
        $jci_GenericBodyValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_GenericBodyValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GenericBodyValidation_0() {
        self.jinit_Validation_0();
        self.initFields_GenericBodyValidation();
        $!jf_body = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    multi method jinit_GenericBodyValidation_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        self.jinit_Validation_0();
        self.initFields_GenericBodyValidation();
        my $nodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_NAME);
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $aBodyNode = $nodeList.item_1($index);
            my $aBodyValueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE, $aBodyNode.getChildNodes_0());
            $!jf_body = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($aBodyValueNode);
        }
        }
        self;
    }
    multi method jinit_GenericBodyValidation_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Validation_0();
        self.initFields_GenericBodyValidation();
        self.getFormData_1($hashMap);
        self;
    }
    method getFormData_1($hashMap is copy) {
        $!jf_body = $hashMap.get_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_NAME);
    }
    method isValid_0() {
        {
            my $isValid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_IS_VALID);
            }
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidNotRequired_3($!jf_body, JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_MIN, JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $isValid = False;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('BodyValidation: ') ~ JR.str($isValid)), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN70648 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70648, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70648;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70648);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            {;
                $stringBuffer.append_1('Error: Data submitted is < ');
                $stringBuffer.appendint_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_MIN);
                $stringBuffer.append_1(' or > ');
                $stringBuffer.appendint_1(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB);
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71300 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71300, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71300;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN71300);
                }
            } }
        }
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method toXmlNode_1($document is copy) {
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_NAME, $!jf_body);
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::bodies::GenericBodyValidation', org::allbinary::logic::visual::transform::template::customizer::bodies::GenericBodyValidation);


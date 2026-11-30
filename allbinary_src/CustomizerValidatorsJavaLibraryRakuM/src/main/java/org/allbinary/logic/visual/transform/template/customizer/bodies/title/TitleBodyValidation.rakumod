# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.bodies.title
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_TitleBodyValidation;

class org::allbinary::logic::visual::transform::template::customizer::bodies::title::TitleBodyValidation is org::allbinary::logic::control::validate::Validation does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_body is rw = Any;
    has $.jf_titleValidation is rw = Any;

    submethod TWEAK() { $jci_TitleBodyValidation or org::allbinary::logic::visual::transform::template::customizer::bodies::title::TitleBodyValidation.jclinit; }

    method jclinit() {
        return if $jci_TitleBodyValidation;
        $jci_TitleBodyValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_TitleBodyValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TitleBodyValidation_0() {
        self.jinit_Validation_0();
        self.initFields_TitleBodyValidation();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_body = $stringUtil.jf_EMPTY_STRING;
        $!jf_titleValidation = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleNotRequiredValidation').new.jinit_TitleNotRequiredValidation_0();
        self;
    }
    multi method jinit_TitleBodyValidation_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        self.jinit_Validation_0();
        self.initFields_TitleBodyValidation();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_CONSTRUCTOR, self, 'Constructor(document)');
        }
        my $nodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_NAME);
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $aBodyNode = $nodeList.item_1($index);
            my $aBodyValueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE, $aBodyNode.getChildNodes_0());
            $!jf_body = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($aBodyValueNode);
            my $titleNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_NAME, $aBodyNode.getChildNodes_0());
            $!jf_titleValidation = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleNotRequiredValidation').new.jinit_TitleNotRequiredValidation_1($titleNode);
            if (($index > 1)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('To Many Body Nodes', self, self.jf_commonStrings.jf_CONSTRUCTOR);
                }
            }
        }
        }
        self;
    }
    multi method jinit_TitleBodyValidation_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Validation_0();
        self.initFields_TitleBodyValidation();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'Constructor(hashmap)');
        }
        self.getFormData_1($hashMap);
        self;
    }
    method getFormData_1($hashMap is copy) {
        $!jf_body = $hashMap.get_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_NAME);
        $!jf_titleValidation = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleNotRequiredValidation').new.jinit_TitleNotRequiredValidation_1($hashMap);
    }
    method isValid_0() {
        {
            my $isValid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('TitleBodyValidation', self, self.jf_commonStrings.jf_IS_VALID);
            }
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidNotRequired_3($!jf_body, JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_MIN, JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $isValid = False;
            }
            if ((!$!jf_titleValidation.isValid_0().booleanValue_0())) {
                $isValid = False;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('TitleBodyValidation: ') ~ JR.str($isValid)), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN71742 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71742, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71742;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71742);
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
                my $jcaughtN72455 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72455, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72455;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN72455);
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
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Title Body: ') ~ JR.s($!jf_body)), self, 'toXmlNode(document)');
        }
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_NAME, $!jf_body);
        $node.appendChild_1($!jf_titleValidation.toXmlNode_1($document));
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::bodies::title::TitleBodyValidation', org::allbinary::logic::visual::transform::template::customizer::bodies::title::TitleBodyValidation);


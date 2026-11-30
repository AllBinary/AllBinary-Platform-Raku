# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.page
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_PageValidation;

class org::allbinary::logic::visual::transform::template::customizer::page::PageValidation is org::allbinary::logic::control::validate::Validation does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_title is rw = Any;

    submethod TWEAK() { $jci_PageValidation or org::allbinary::logic::visual::transform::template::customizer::page::PageValidation.jclinit; }

    method jclinit() {
        return if $jci_PageValidation;
        $jci_PageValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_PageValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PageValidation_0() {
        self.jinit_Validation_0();
        self.initFields_PageValidation();
        $!jf_title = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleValidation').new.jinit_TitleValidation_0();
        self;
    }
    multi method jinit_PageValidation_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        self.jinit_Validation_0();
        self.initFields_PageValidation();
        my $node = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_NAME, $document.getElementsByTagName_1(JR.c('org::allbinary::business::page::PageData').getInstance_0().jf_NAME));
        $!jf_title = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleValidation').new.jinit_TitleValidation_1($node);
        self;
    }
    multi method jinit_PageValidation_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Validation_0();
        self.initFields_PageValidation();
        self.getFormData_1($hashMap);
        self;
    }
    method getFormData_1($hashMap is copy) {
        $!jf_title = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleValidation').new.jinit_TitleValidation_1($hashMap);
    }
    method isValid_0() {
        {
            my $valid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('PageValidation', self, self.jf_commonStrings.jf_IS_VALID);
            }
            if ((!$!jf_title.isValid_0().booleanValue_0())) {
                $valid = False;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('PageValidation: ') ~ JR.str($valid)), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $valid;
            CATCH { default {
                my $jcaughtN69989 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69989, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69989;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69989);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((!$!jf_title.isValid_0().booleanValue_0())) {
                $stringBuffer.append_1($!jf_title.validationInfo_0());
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70575 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70575, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70575;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN70575);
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
        my $node = $document.createElement_1(JR.c('org::allbinary::business::page::PageData').getInstance_0().jf_NAME);
        $node.appendChild_1($!jf_title.toXmlNode_1($document));
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::page::PageValidation', org::allbinary::logic::visual::transform::template::customizer::page::PageValidation);


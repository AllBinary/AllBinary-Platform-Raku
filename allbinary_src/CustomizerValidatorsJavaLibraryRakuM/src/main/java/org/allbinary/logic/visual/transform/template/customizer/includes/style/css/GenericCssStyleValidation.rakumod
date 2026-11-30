# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_GenericCssStyleValidation;

class org::allbinary::logic::visual::transform::template::customizer::includes::style::css::GenericCssStyleValidation is org::allbinary::logic::control::validate::Validation does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_GenericCssStyleValidation or org::allbinary::logic::visual::transform::template::customizer::includes::style::css::GenericCssStyleValidation.jclinit; }

    method jclinit() {
        return if $jci_GenericCssStyleValidation;
        $jci_GenericCssStyleValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_GenericCssStyleValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GenericCssStyleValidation_0() {
        self.jinit_Validation_0();
        self.initFields_GenericCssStyleValidation();
        self;
    }
    multi method jinit_GenericCssStyleValidation_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        self.jinit_Validation_0();
        self.initFields_GenericCssStyleValidation();
        my $nodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::dhtml::style::StylesData').getInstance_0().jf_NAME);
        self;
    }
    multi method jinit_GenericCssStyleValidation_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Validation_0();
        self.initFields_GenericCssStyleValidation();
        self.getFormData_1($hashMap);
        self;
    }
    method getFormData_1($hashMap is copy) {
    }
    method isValid_0() {
        {
            my $isValid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_IS_VALID);
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('End: ') ~ JR.str($isValid)), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN69838 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69838, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69838;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69838);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70367 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70367, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70367;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN70367);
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
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_NAME, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::includes::style::css::GenericCssStyleValidation', org::allbinary::logic::visual::transform::template::customizer::includes::style::css::GenericCssStyleValidation);


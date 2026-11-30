# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_HeadingValidation;

class org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingValidation is org::allbinary::logic::control::validate::Validation does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_title is rw = Any;
    has $.jf_logo is rw = Any;

    submethod TWEAK() { $jci_HeadingValidation or org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingValidation.jclinit; }

    method jclinit() {
        return if $jci_HeadingValidation;
        $jci_HeadingValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_HeadingValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_HeadingValidation_0() {
        self.jinit_Validation_0();
        self.initFields_HeadingValidation();
        $!jf_title = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleValidation').new.jinit_TitleValidation_0();
        $!jf_logo = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoValidation').new.jinit_LogoValidation_0();
        self;
    }
    multi method jinit_HeadingValidation_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        self.jinit_Validation_0();
        self.initFields_HeadingValidation();
        my $headingNodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingData').jsget_NAME);
        my $titleNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_NAME, $headingNodeList.item_1(0).getChildNodes_0());
        my $logoNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_NAME, $headingNodeList.item_1(0).getChildNodes_0());
        $!jf_title = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleValidation').new.jinit_TitleValidation_1($titleNode);
        $!jf_logo = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoValidation').new.jinit_LogoValidation_1($logoNode);
        self;
    }
    multi method jinit_HeadingValidation_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Validation_0();
        self.initFields_HeadingValidation();
        self.getFormData_1($hashMap);
        self;
    }
    method getFormData_1($hashMap is copy) {
        $!jf_title = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleValidation').new.jinit_TitleValidation_1($hashMap);
        $!jf_logo = JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoValidation').new.jinit_LogoValidation_1($hashMap);
    }
    method isValid_0() {
        {
            my $valid = True;
            my $titleValid = True;
            my $logoValid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_IS_VALID);
            }
            if ((!$!jf_title.isValid_0().booleanValue_0())) {
                $titleValid = False;
            }
            if ((!$!jf_logo.isValid_0().booleanValue_0())) {
                $logoValid = False;
            } else {
                $!jf_logo.processLogoFile_0();
            }
            if (((!$titleValid.booleanValue_0()) && (!$logoValid.booleanValue_0()))) {
                $valid = False;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('HeadingValidation: ') ~ JR.str($valid)), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $valid;
            CATCH { default {
                my $jcaughtN70673 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70673, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70673;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70673);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $valid = True;
            my $titleValid = True;
            my $logoValid = True;
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((!$!jf_title.isValid_0().booleanValue_0())) {
                $titleValid = False;
            }
            if ((!$!jf_logo.isValid_0().booleanValue_0())) {
                $logoValid = False;
            }
            if (((!$titleValid.booleanValue_0()) && (!$logoValid.booleanValue_0()))) {
                $valid = False;
            }
            if ((!$valid.booleanValue_0())) {
                $stringBuffer.append_1('Include a title and/or logo for the header.');
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71557 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71557, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71557;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN71557);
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
        my $node = $document.createElement_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingData').jsget_NAME);
        $node.appendChild_1($!jf_logo.toXmlNode_1($document));
        $node.appendChild_1($!jf_title.toXmlNode_1($document));
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingValidation', org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingValidation);


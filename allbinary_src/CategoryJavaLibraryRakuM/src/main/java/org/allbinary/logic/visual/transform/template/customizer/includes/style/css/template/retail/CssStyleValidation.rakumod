# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_CssStyleValidation;

class org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation is org::allbinary::logic::control::validate::Validation does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_cssStyleElementVector is rw = Any;

    submethod TWEAK() { $jci_CssStyleValidation or org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation.jclinit; }

    method jclinit() {
        return if $jci_CssStyleValidation;
        $jci_CssStyleValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_CssStyleValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CssStyleValidation_0() {
        self.jinit_Validation_0();
        self.initFields_CssStyleValidation();
        $!jf_cssStyleElementVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    multi method jinit_CssStyleValidation_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        self.jinit_Validation_0();
        self.initFields_CssStyleValidation();
        $!jf_cssStyleElementVector = JR.c('org::allbinary::logic::visual::dhtml::style::StylesValidationFactory').getInstance_0().getInstance_1($document);
        self;
    }
    multi method jinit_CssStyleValidation_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Validation_0();
        self.initFields_CssStyleValidation();
        $!jf_cssStyleElementVector = JR.c('org::allbinary::logic::visual::dhtml::style::StylesValidationFactory').getInstance_1($hashMap);
        self;
    }
    method isValid_0() {
        {
            my $isValid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_IS_VALID);
            }
            my $size = $!jf_cssStyleElementVector.size_0();
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                my $styleValidationInterface = $!jf_cssStyleElementVector.get_1($i);
                if ((!$styleValidationInterface.isValid_0().booleanValue_0())) {
                    $isValid = False;
                }
            }
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('End: ') ~ JR.str($isValid)), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN70677 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70677, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70677;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70677);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71460 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71460, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71460;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN71460);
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
        my $node = $document.createElement_1(JR.c('org::allbinary::logic::visual::dhtml::style::StylesData').getInstance_0().jf_NAME);
        my $styleNode = $document.createElement_1(JR.c('org::allbinary::logic::visual::dhtml::style::StyleData').getInstance_0().jf_NAME);
        $node.appendChild_1($styleNode);
        my $size = $!jf_cssStyleElementVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $styleDomNodeInterface = $!jf_cssStyleElementVector.get_1($i);
            $styleNode.appendChild_1($styleDomNodeInterface.toXmlNode_1($document));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation', org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation);


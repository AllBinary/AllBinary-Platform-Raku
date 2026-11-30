# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property.font
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyView;
need org::allbinary::logic::control::validate::ValidationInterface;
my $jci_FontFamilyValidation;

class org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyValidation is org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyView does org::allbinary::logic::control::validate::ValidationInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_FontFamilyValidation or org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyValidation.jclinit; }

    method jclinit() {
        return if $jci_FontFamilyValidation;
        $jci_FontFamilyValidation = True;
        org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyView.jclinit;
    }

    method initFields_FontFamilyValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_FontFamilyValidation_0() {
        self.jinit_FontFamilyView_0();
        self.initFields_FontFamilyValidation();
        self;
    }
    method jinit_FontFamilyValidation_1($node is copy) {
        self.jinit_FontFamilyView_1($node);
        self.initFields_FontFamilyValidation();
        self;
    }
    method isValid_0() {
        {
            my $valid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('FontFamilyValidation', self, self.jf_commonStrings.jf_IS_VALID);
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('CssValidation: ') ~ JR.str($valid)), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $valid;
            CATCH { default {
                my $jcaughtN69236 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69236, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69236;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate data', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69236);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Css Font Family Property Validation Error');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN69765 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69765, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69765;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation info error', self, 'validationInfo()', $e);
            }
            return 'Error Validating Data';
                } else {
                    JR.throw($jcaughtN69765);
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
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyValidation', org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyValidation);


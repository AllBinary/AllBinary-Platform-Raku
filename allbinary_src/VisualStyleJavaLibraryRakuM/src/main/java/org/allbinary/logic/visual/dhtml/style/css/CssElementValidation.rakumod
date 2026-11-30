# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::style::css::CssElementView;
need org::allbinary::logic::control::validate::ValidationInterface;
my $jci_CssElementValidation;

class org::allbinary::logic::visual::dhtml::style::css::CssElementValidation is org::allbinary::logic::visual::dhtml::style::css::CssElementView does org::allbinary::logic::control::validate::ValidationInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CssElementValidation or org::allbinary::logic::visual::dhtml::style::css::CssElementValidation.jclinit; }

    method jclinit() {
        return if $jci_CssElementValidation;
        $jci_CssElementValidation = True;
        org::allbinary::logic::visual::dhtml::style::css::CssElementView.jclinit;
    }

    method initFields_CssElementValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CssElementValidation_0() {
        self.jinit_CssElementView_0();
        self.initFields_CssElementValidation();
        self;
    }
    method jinit_CssElementValidation_1($node is copy) {
        self.jinit_CssElementView_1($node);
        self.initFields_CssElementValidation();
        self;
    }
    method isValid_0() {
        {
            my $valid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('CssElementValidation', self, self.jf_commonStrings.jf_IS_VALID);
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('CssElementValidation: ') ~ JR.str($valid)), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $valid;
            CATCH { default {
                my $jcaughtN69203 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69203, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69203;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate data', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69203);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.getValue_0());
            $stringBuffer.append_1(' Css Style is not valid.');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN69721 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69721, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69721;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation info error', self, 'validationInfo()', $e);
            }
            return 'Error Validating Data';
                } else {
                    JR.throw($jcaughtN69721);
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


JR.register('org::allbinary::logic::visual::dhtml::style::css::CssElementValidation', org::allbinary::logic::visual::dhtml::style::css::CssElementValidation);


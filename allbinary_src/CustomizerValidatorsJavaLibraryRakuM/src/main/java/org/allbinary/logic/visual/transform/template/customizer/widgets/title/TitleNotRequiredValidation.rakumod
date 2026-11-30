# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleView;
need org::allbinary::logic::control::validate::ValidationInterface;
my $jci_TitleNotRequiredValidation;

class org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleNotRequiredValidation is org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleView does org::allbinary::logic::control::validate::ValidationInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TitleNotRequiredValidation or org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleNotRequiredValidation.jclinit; }

    method jclinit() {
        return if $jci_TitleNotRequiredValidation;
        $jci_TitleNotRequiredValidation = True;
        org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleView.jclinit;
    }

    method initFields_TitleNotRequiredValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TitleNotRequiredValidation_0() {
        self.jinit_TitleView_0();
        self.initFields_TitleNotRequiredValidation();
        self;
    }
    multi method jinit_TitleNotRequiredValidation_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_TitleView_1($node);
        self.initFields_TitleNotRequiredValidation();
        self;
    }
    multi method jinit_TitleNotRequiredValidation_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_TitleView_1($hashMap);
        self.initFields_TitleNotRequiredValidation();
        self;
    }
    method isValid_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_IS_VALID);
            }
            my $valid = True;
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidNotRequired_3(self.getTitle_0(), 0, JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_MAXLEN))) {
                $valid = False;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Title: ');
                $stringBuffer.append_1(self.getTitle_0());
                $stringBuffer.append_1('End: ');
                $stringBuffer.appendboolean_1($valid);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $valid;
            CATCH { default {
                my $jcaughtN69621 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69621, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69621;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69621);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Title is not valid.');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70418 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70418, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70418;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN70418);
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


JR.register('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleNotRequiredValidation', org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleNotRequiredValidation);


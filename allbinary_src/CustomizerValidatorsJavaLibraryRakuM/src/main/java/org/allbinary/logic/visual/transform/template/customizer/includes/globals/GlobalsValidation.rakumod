# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.globals
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_GlobalsValidation;

class org::allbinary::logic::visual::transform::template::customizer::includes::globals::GlobalsValidation is org::allbinary::logic::control::validate::Validation does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;

    submethod TWEAK() { $jci_GlobalsValidation or org::allbinary::logic::visual::transform::template::customizer::includes::globals::GlobalsValidation.jclinit; }

    method jclinit() {
        return if $jci_GlobalsValidation;
        $jci_GlobalsValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_GlobalsValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_GlobalsValidation_1($storeName is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Validation_0();
        self.initFields_GlobalsValidation();
        $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
        self;
    }
    multi method jinit_GlobalsValidation_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        self.jinit_Validation_0();
        self.initFields_GlobalsValidation();
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED));
        self;
    }
    method isValid_0() {
        {
            my $valid = True;
            return $valid;
            CATCH { default {
                my $jcaughtN70670 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70670, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70670;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70670);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70947 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70947, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70947;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN70947);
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
        my $node = $document.createElement_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::includes::globals::GlobalsData').jsget_NAME);
        $node.appendChild_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontView').new.jinit_StoreFrontView_1($!jf_storeFrontInterface).toXmlNode_1($document));
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::includes::globals::GlobalsValidation', org::allbinary::logic::visual::transform::template::customizer::includes::globals::GlobalsValidation);


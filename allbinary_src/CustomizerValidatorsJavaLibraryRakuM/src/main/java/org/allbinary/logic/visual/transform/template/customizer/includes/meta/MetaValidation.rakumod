# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_MetaValidation;

class org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation is org::allbinary::logic::control::validate::Validation does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_label is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_httpEquiv is rw = Any;
    has $.jf_content is rw = Any;

    submethod TWEAK() { $jci_MetaValidation or org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation.jclinit; }

    method jclinit() {
        return if $jci_MetaValidation;
        $jci_MetaValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_MetaValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_MetaValidation_4($htmlMetaAttributeData is copy, $label is copy, $attributeValue is copy, $contentValue is copy) {
        self.jinit_Validation_0();
        self.initFields_MetaValidation();
        $!jf_label = $label;
        if ($htmlMetaAttributeData.equals_1(JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory').getInstance_0().jf_HTTP_EQUIV)) {
            $!jf_httpEquiv = $attributeValue;
        } elsif ($htmlMetaAttributeData.equals_1(JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory').getInstance_0().jf_NAME)) {
            $!jf_name = $attributeValue;
        }
        $!jf_content = $contentValue;
        self;
    }
    method jinit_MetaValidation_1($document is copy) {
        self.jinit_Validation_0();
        self.initFields_MetaValidation();
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED));
        self;
    }
    method isValid_0() {
        {
            my $valid = True;
            return $valid;
            CATCH { default {
                my $jcaughtN70892 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70892, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70892;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70892);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71169 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71169, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71169;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN71169);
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
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $htmlMetaAttributeDataFactory = JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory').getInstance_0();
        $hashMap.put_2(JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData').getInstance_0().jf_LABEL.toString_0(), $!jf_label);
        $hashMap.put_2($htmlMetaAttributeDataFactory.jf_NAME.toString_0(), $!jf_name);
        $hashMap.put_2($htmlMetaAttributeDataFactory.jf_HTTP_EQUIV.toString_0(), $!jf_httpEquiv);
        $hashMap.put_2($htmlMetaAttributeDataFactory.jf_CONTENT.toString_0(), $!jf_content);
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaData').getInstance_0().jf_NAME.toString_0(), self.toHashMap_0());
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation', org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation);


# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_MetasValidation;

class org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetasValidation is org::allbinary::logic::control::validate::Validation does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_metaValidationVector is rw = Any;

    submethod TWEAK() { $jci_MetasValidation or org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetasValidation.jclinit; }

    method jclinit() {
        return if $jci_MetasValidation;
        $jci_MetasValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_MetasValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_MetasValidation_1($storeName is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Validation_0();
        self.initFields_MetasValidation();
        $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
        $!jf_metaValidationVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $contentValue = (JR.s($!jf_storeFrontInterface.getName_0()) ~ JR.s(' E-Commerce Site'));
        my $keywordsMetaValidation = JR.c('org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation').new.jinit_MetaValidation_4(JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory').getInstance_0().jf_NAME, 'Keywords', JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData').getInstance_0().jf_KEYWORDS, $contentValue);
        my $abstractMetaValidation = JR.c('org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation').new.jinit_MetaValidation_4(JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory').getInstance_0().jf_NAME, 'Abstract', JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData').getInstance_0().jf_ABSTRACT, $contentValue);
        my $descriptionMetaValidation = JR.c('org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetaValidation').new.jinit_MetaValidation_4(JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeDataFactory').getInstance_0().jf_NAME, 'Description', JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeValuesData').getInstance_0().jf_DESCRIPTION, $contentValue);
        $!jf_metaValidationVector.add_1($keywordsMetaValidation);
        $!jf_metaValidationVector.add_1($abstractMetaValidation);
        $!jf_metaValidationVector.add_1($descriptionMetaValidation);
        self;
    }
    multi method jinit_MetasValidation_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        self.jinit_Validation_0();
        self.initFields_MetasValidation();
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_NOT_IMPLEMENTED));
        self;
    }
    method isValid_0() {
        {
            my $valid = True;
            return $valid;
            CATCH { default {
                my $jcaughtN72446 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72446, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72446;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN72446);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN72723 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72723, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72723;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN72723);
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
        my $node = $document.createElement_1(JR.c('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetasData').getInstance_0().jf_NAME);
        my $metaArray = $!jf_metaValidationVector.toArrayType_1(JR.newArray($!jf_metaValidationVector.size_0(), Any));
        my $size = $metaArray.elems;
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $metaValidation = $metaArray[$i];
            $node.appendChild_1($metaValidation.toXmlNode_1($document));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetasValidation', org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetasValidation);


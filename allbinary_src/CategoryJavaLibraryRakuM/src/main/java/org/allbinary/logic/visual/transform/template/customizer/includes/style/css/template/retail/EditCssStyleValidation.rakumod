# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation;
need org::allbinary::logic::control::validate::ValidationInterface;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_EditCssStyleValidation;

class org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::EditCssStyleValidation is org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation does org::allbinary::logic::control::validate::ValidationInterface does org::allbinary::data::tree::dom::DomNodeInterface {

    submethod TWEAK() { $jci_EditCssStyleValidation or org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::EditCssStyleValidation.jclinit; }

    method jclinit() {
        return if $jci_EditCssStyleValidation;
        $jci_EditCssStyleValidation = True;
        org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation.jclinit;
    }

    method initFields_EditCssStyleValidation() {
        self;
    }
    method jinit_EditCssStyleValidation_0() {
        self.jinit_CssStyleValidation_0();
        self.initFields_EditCssStyleValidation();
        self;
    }
    multi method jinit_EditCssStyleValidation_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        self.jinit_CssStyleValidation_1($document);
        self.initFields_EditCssStyleValidation();
        self;
    }
    multi method jinit_EditCssStyleValidation_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_CssStyleValidation_1($hashMap);
        self.initFields_EditCssStyleValidation();
        self;
    }
    method isValid_0() {
        return self.org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation::isValid_0();
    }
    method validationInfo_0() {
        return self.org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation::validationInfo_0();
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
        $styleNode.appendChild_1(JR.c('org::allbinary::logic::visual::dhtml::style::color::ColorsView').new.jinit_ColorsView_0().toXmlNode_1($document));
        my $size = self.jf_cssStyleElementVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $styleDomNodeInterface = self.jf_cssStyleElementVector.get_1($i);
            $styleNode.appendChild_1($styleDomNodeInterface.toXmlNode_1($document));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::EditCssStyleValidation', org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::EditCssStyleValidation);


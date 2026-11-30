# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_ThemesValidation;

class org::allbinary::logic::visual::theme::ThemesValidation is org::allbinary::logic::control::validate::Validation does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_themeVector is rw = Any;

    submethod TWEAK() { $jci_ThemesValidation or org::allbinary::logic::visual::theme::ThemesValidation.jclinit; }

    method jclinit() {
        return if $jci_ThemesValidation;
        $jci_ThemesValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_ThemesValidation() {
        self;
    }
    method jinit_ThemesValidation_0() {
        self.jinit_Validation_0();
        self.initFields_ThemesValidation();
        $!jf_themeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    multi method jinit_ThemesValidation_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Validation_0();
        self.initFields_ThemesValidation();
        self;
    }
    multi method jinit_ThemesValidation_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Validation_0();
        self.initFields_ThemesValidation();
        self;
    }
    method isValid_0() {
        return True;
    }
    method validationInfo_0() {
        return Any;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::logic::visual::theme::ThemesData').getInstance_0().jf_NAME);
        my $size = $!jf_themeVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $themeDomNodeInterface = $!jf_themeVector.get_1($i);
            $node.appendChild_1($themeDomNodeInterface.toXmlNode_1($document));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::theme::ThemesValidation', org::allbinary::logic::visual::theme::ThemesValidation);


# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
use v6.d;
need JR;
need java::lang::Object;
my $jci_CssPropertyValidationFactory;

class org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValidationFactory is java::lang::Object {

    submethod TWEAK() { $jci_CssPropertyValidationFactory or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValidationFactory.jclinit; }

    method jclinit() {
        return if $jci_CssPropertyValidationFactory;
        $jci_CssPropertyValidationFactory = True;
    }

    method initFields_CssPropertyValidationFactory() {
        self;
    }
    method jinit_CssPropertyValidationFactory_0() {
        self.jinit_Object_0();
        self.initFields_CssPropertyValidationFactory();
        self;
    }
    method getInstance_1($node is copy) {
        $jci_CssPropertyValidationFactory or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValidationFactory.jclinit;
        return JR.c('org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyValidation').new.jinit_FontFamilyValidation_1($node);
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValidationFactory', org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValidationFactory);


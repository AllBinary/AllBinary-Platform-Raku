# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css
use v6.d;
need JR;
need java::lang::Object;
my $jci_CssElementValidationFactory;

class org::allbinary::logic::visual::dhtml::style::css::CssElementValidationFactory is java::lang::Object {

    submethod TWEAK() { $jci_CssElementValidationFactory or org::allbinary::logic::visual::dhtml::style::css::CssElementValidationFactory.jclinit; }

    method jclinit() {
        return if $jci_CssElementValidationFactory;
        $jci_CssElementValidationFactory = True;
    }

    method initFields_CssElementValidationFactory() {
        self;
    }
    method jinit_CssElementValidationFactory_0() {
        self.jinit_Object_0();
        self.initFields_CssElementValidationFactory();
        self;
    }
    method getInstance_1($node is copy) {
        $jci_CssElementValidationFactory or org::allbinary::logic::visual::dhtml::style::css::CssElementValidationFactory.jclinit;
        return JR.c('org::allbinary::logic::visual::dhtml::style::css::CssElementValidation').new.jinit_CssElementValidation_1($node);
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::CssElementValidationFactory', org::allbinary::logic::visual::dhtml::style::css::CssElementValidationFactory);


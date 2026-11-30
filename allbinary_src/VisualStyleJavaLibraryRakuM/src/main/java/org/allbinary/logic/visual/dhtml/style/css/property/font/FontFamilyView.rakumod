# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property.font
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyView;
my $jci_FontFamilyView;

class org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyView is org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyView {

    submethod TWEAK() { $jci_FontFamilyView or org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyView.jclinit; }

    method jclinit() {
        return if $jci_FontFamilyView;
        $jci_FontFamilyView = True;
        org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyView.jclinit;
    }

    method initFields_FontFamilyView() {
        self;
    }
    method jinit_FontFamilyView_0() {
        self.jinit_CssPropertyView_1(JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssProperty').new.jinit_CssProperty_1(JR.c('org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyData').getInstance_0().jf_VALUE));
        self.initFields_FontFamilyView();
        self;
    }
    method jinit_FontFamilyView_1($node is copy) {
        self.jinit_CssPropertyView_1(JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssProperty').new.jinit_CssProperty_1($node));
        self.initFields_FontFamilyView();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyView', org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyView);


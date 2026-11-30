# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_CssPropertyView;

class org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_commonStrings is rw = Any;
    has $.jf_cssProperty is rw = Any;

    submethod TWEAK() { $jci_CssPropertyView or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyView.jclinit; }

    method jclinit() {
        return if $jci_CssPropertyView;
        $jci_CssPropertyView = True;
    }

    method initFields_CssPropertyView() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    multi method jinit_CssPropertyView_1($name is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_CssPropertyView();
        $!jf_cssProperty = JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssProperty').new.jinit_CssProperty_1($name);
        self;
    }
    multi method jinit_CssPropertyView_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_CssPropertyView();
        $!jf_cssProperty = JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssProperty').new.jinit_CssProperty_1($node);
        self;
    }
    multi method jinit_CssPropertyView_1($cssProperty is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssProperty')) }) {
        self.jinit_Object_0();
        self.initFields_CssPropertyView();
        $!jf_cssProperty = $cssProperty;
        self;
    }
    method getProperty_0() {
        return $!jf_cssProperty;
    }
    method toXmlNode_1($document is copy) {
        return $!jf_cssProperty.toXmlNode_1($document);
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyView', org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyView);


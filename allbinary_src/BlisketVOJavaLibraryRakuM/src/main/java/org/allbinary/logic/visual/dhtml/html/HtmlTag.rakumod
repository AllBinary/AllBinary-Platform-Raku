# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlTag;

class org::allbinary::logic::visual::dhtml::html::HtmlTag is java::lang::Object {
    has $.jf_otherAttributes is rw = Any;

    submethod TWEAK() { $jci_HtmlTag or org::allbinary::logic::visual::dhtml::html::HtmlTag.jclinit; }

    method jclinit() {
        return if $jci_HtmlTag;
        $jci_HtmlTag = True;
    }

    method initFields_HtmlTag() {
        self;
    }
    method jinit_HtmlTag_0() {
        self.jinit_Object_0();
        self.initFields_HtmlTag();
        $!jf_otherAttributes = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        self;
    }
    method addAttribute_2($key is copy, $value is copy) {
        $!jf_otherAttributes.put_2($key, $value);
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::HtmlTag', org::allbinary::logic::visual::dhtml::html::HtmlTag);


# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlAnchor;

class org::allbinary::logic::visual::dhtml::html::HtmlAnchor is java::lang::Object {

    submethod TWEAK() { $jci_HtmlAnchor or org::allbinary::logic::visual::dhtml::html::HtmlAnchor.jclinit; }

    method jclinit() {
        return if $jci_HtmlAnchor;
        $jci_HtmlAnchor = True;
    }

    method initFields_HtmlAnchor() {
        self;
    }
    method jinit_HtmlAnchor_0() {
        self.jinit_Object_0();
        self.initFields_HtmlAnchor();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::HtmlAnchor', org::allbinary::logic::visual::dhtml::html::HtmlAnchor);


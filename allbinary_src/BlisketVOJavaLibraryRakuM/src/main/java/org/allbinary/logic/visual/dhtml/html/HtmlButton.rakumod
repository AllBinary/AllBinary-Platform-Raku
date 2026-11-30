# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlButton;

class org::allbinary::logic::visual::dhtml::html::HtmlButton is java::lang::Object {

    submethod TWEAK() { $jci_HtmlButton or org::allbinary::logic::visual::dhtml::html::HtmlButton.jclinit; }

    method jclinit() {
        return if $jci_HtmlButton;
        $jci_HtmlButton = True;
    }

    method initFields_HtmlButton() {
        self;
    }
    method jinit_HtmlButton_0() {
        self.jinit_Object_0();
        self.initFields_HtmlButton();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::HtmlButton', org::allbinary::logic::visual::dhtml::html::HtmlButton);


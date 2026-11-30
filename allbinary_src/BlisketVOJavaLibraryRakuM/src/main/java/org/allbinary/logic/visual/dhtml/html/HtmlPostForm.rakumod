# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::dhtml::html::HtmlForm;
my $jci_HtmlPostForm;

class org::allbinary::logic::visual::dhtml::html::HtmlPostForm is org::allbinary::logic::visual::dhtml::html::HtmlForm {

    submethod TWEAK() { $jci_HtmlPostForm or org::allbinary::logic::visual::dhtml::html::HtmlPostForm.jclinit; }

    method jclinit() {
        return if $jci_HtmlPostForm;
        $jci_HtmlPostForm = True;
        org::allbinary::logic::visual::dhtml::html::HtmlForm.jclinit;
    }

    method initFields_HtmlPostForm() {
        self;
    }
    method jinit_HtmlPostForm_1($action is copy) {
        self.jinit_HtmlForm_1($action);
        self.initFields_HtmlPostForm();
        self.setPost_0();
        self;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::HtmlPostForm', org::allbinary::logic::visual::dhtml::html::HtmlPostForm);


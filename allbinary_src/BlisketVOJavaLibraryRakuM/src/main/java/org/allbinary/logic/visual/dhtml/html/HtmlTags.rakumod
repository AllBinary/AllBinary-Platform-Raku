# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlTags;

class org::allbinary::logic::visual::dhtml::html::HtmlTags is java::lang::Object {
    has $.jf_htmlTagVector is rw = Any;

    submethod TWEAK() { $jci_HtmlTags or org::allbinary::logic::visual::dhtml::html::HtmlTags.jclinit; }

    method jclinit() {
        return if $jci_HtmlTags;
        $jci_HtmlTags = True;
    }

    method initFields_HtmlTags() {
        self;
    }
    method jinit_HtmlTags_0() {
        self.jinit_Object_0();
        self.initFields_HtmlTags();
        $!jf_htmlTagVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method get_1($index is copy) {
        return $!jf_htmlTagVector.get_1($index);
    }
    method add_1($htmlTag is copy) {
        $!jf_htmlTagVector.add_1($htmlTag);
    }
    method size_0() {
        return $!jf_htmlTagVector.size_0();
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::HtmlTags', org::allbinary::logic::visual::dhtml::html::HtmlTags);


# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta
use v6.d;
need JR;
need java::lang::Object;
my $jci_HtmlMetaAttributeData;

class org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData is java::lang::Object {
    has $.jf_id is rw = 0;
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_HtmlMetaAttributeData or org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData.jclinit; }

    method jclinit() {
        return if $jci_HtmlMetaAttributeData;
        $jci_HtmlMetaAttributeData = True;
    }

    method initFields_HtmlMetaAttributeData() {
        self;
    }
    method jinit_HtmlMetaAttributeData_2($id is copy, $value is copy) {
        self.jinit_Object_0();
        self.initFields_HtmlMetaAttributeData();
        $!jf_name = $value;
        $!jf_id = $id;
        self;
    }
    method equals_1($htmlMetaAttributeData is copy) {
        if ((JR.same($htmlMetaAttributeData.jf_id, $!jf_id))) {
            return True;
        } else {
            return False;
        }
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData', org::allbinary::logic::visual::dhtml::html::head::meta::HtmlMetaAttributeData);


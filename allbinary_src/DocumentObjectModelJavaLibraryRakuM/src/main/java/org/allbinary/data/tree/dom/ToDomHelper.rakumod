# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_ToDomHelper;

class org::allbinary::data::tree::dom::ToDomHelper is java::lang::Object {

    submethod TWEAK() { $jci_ToDomHelper or org::allbinary::data::tree::dom::ToDomHelper.jclinit; }

    method jclinit() {
        return if $jci_ToDomHelper;
        $jci_ToDomHelper = True;
    }

    method initFields_ToDomHelper() {
        self;
    }
    method jinit_ToDomHelper_0() {
        self.jinit_Object_0();
        self.initFields_ToDomHelper();
        self;
    }
    method convertNull_1($value is copy) {
        $jci_ToDomHelper or org::allbinary::data::tree::dom::ToDomHelper.jclinit;
        if ((!($value).defined)) {
            $value = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING;
        }
        return $value;
    }
}


JR.register('org::allbinary::data::tree::dom::ToDomHelper', org::allbinary::data::tree::dom::ToDomHelper);


# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_DomNodeListHelper;

class org::allbinary::data::tree::dom::DomNodeListHelper is java::lang::Object {

    submethod TWEAK() { $jci_DomNodeListHelper or org::allbinary::data::tree::dom::DomNodeListHelper.jclinit; }

    method jclinit() {
        return if $jci_DomNodeListHelper;
        $jci_DomNodeListHelper = True;
    }

    method initFields_DomNodeListHelper() {
        self;
    }

    method jinit_DomNodeListHelper_0() {
        self.jinit_Object_0();
        self.initFields_DomNodeListHelper();
        self;
    }
    method getVector_1($nodeList is copy) {
        $jci_DomNodeListHelper or org::allbinary::data::tree::dom::DomNodeListHelper.jclinit;
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $nodeList.getLength_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $vector.add_1(JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($nodeList.item_1($index)));
        }
        }
        return $vector;
    }
}


JR.register('org::allbinary::data::tree::dom::DomNodeListHelper', org::allbinary::data::tree::dom::DomNodeListHelper);


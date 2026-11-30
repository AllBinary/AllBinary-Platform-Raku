# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_DomSearchHelper;

class org::allbinary::data::tree::dom::DomSearchHelper is java::lang::Object {

    submethod TWEAK() { $jci_DomSearchHelper or org::allbinary::data::tree::dom::DomSearchHelper.jclinit; }

    method jclinit() {
        return if $jci_DomSearchHelper;
        $jci_DomSearchHelper = True;
    }

    method initFields_DomSearchHelper() {
        self;
    }
    method jinit_DomSearchHelper_0() {
        self.jinit_Object_0();
        self.initFields_DomSearchHelper();
        self;
    }
    method getNodeNoThrow_2($nodeName is copy, $nodeList is copy) {
        $jci_DomSearchHelper or org::allbinary::data::tree::dom::DomSearchHelper.jclinit;
        my $numberOfNodes = $nodeList.getLength_0();
        {
            my $index = 0;
            loop (; ($index < $numberOfNodes); JR.inc('INT', $index, 1)) {
            my $node = $nodeList.item_1($index);
            if (($node.getNodeName_0().compareTo_1($nodeName) == 0)) {
                return $node;
            }
        }
        }
        return Any;
    }
    method getNode_2($nodeName is copy, $nodeList is copy) {
        $jci_DomSearchHelper or org::allbinary::data::tree::dom::DomSearchHelper.jclinit;
        my $node = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2($nodeName, $nodeList);
        if ((($node).defined)) {
            return $node;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s($nodeName) ~ JR.s(' Node Not Found in search'))));
        }
    }
    method getChildNodeList_2($nodeName is copy, $nodeList is copy) {
        $jci_DomSearchHelper or org::allbinary::data::tree::dom::DomSearchHelper.jclinit;
        my $node = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($nodeName, $nodeList);
        return $node.getChildNodes_0();
    }
    method getAllNodes_2($nodeName is copy, $nodeList is copy) {
        $jci_DomSearchHelper or org::allbinary::data::tree::dom::DomSearchHelper.jclinit;
        my $vector = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodesNoThrow_2($nodeName, $nodeList);
        if ((!($vector).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s($nodeName) ~ JR.s(' Node Not Found in search'))));
        } else {
            return $vector;
        }
    }
    method getAllNodesNoThrow_2($nodeName is copy, $nodeList is copy) {
        $jci_DomSearchHelper or org::allbinary::data::tree::dom::DomSearchHelper.jclinit;
        my $nodeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $numberOfNodes = $nodeList.getLength_0();
        {
            my $index = 0;
            loop (; ($index < $numberOfNodes); JR.inc('INT', $index, 1)) {
            my $node = $nodeList.item_1($index);
            if (($node.getNodeName_0().compareTo_1($nodeName) == 0)) {
                $nodeVector.add_1($node);
            }
        }
        }
        return $nodeVector;
    }
}


JR.register('org::allbinary::data::tree::dom::DomSearchHelper', org::allbinary::data::tree::dom::DomSearchHelper);


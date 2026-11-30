# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_DomNodeHelper;

class org::allbinary::data::tree::dom::DomNodeHelper is java::lang::Object {

    submethod TWEAK() { $jci_DomNodeHelper or org::allbinary::data::tree::dom::DomNodeHelper.jclinit; }

    method jclinit() {
        return if $jci_DomNodeHelper;
        $jci_DomNodeHelper = True;
    }

    method initFields_DomNodeHelper() {
        self;
    }
    method jinit_DomNodeHelper_0() {
        self.jinit_Object_0();
        self.initFields_DomNodeHelper();
        self;
    }
    method getFirstChildElement_1($parentNode is copy) {
        $jci_DomNodeHelper or org::allbinary::data::tree::dom::DomNodeHelper.jclinit;
        my $node = $parentNode.getFirstChild_0();
        if (((($node).defined) && (!JR.same($node.getNodeType_0(), JR.c('org::w3c::dom::Node').jsget_ELEMENT_NODE)))) {
            my $nodeList = $parentNode.getChildNodes_0();
            {
                my $index = 0;
                loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                $node = $nodeList.item_1($index);
                if ((JR.same($node.getNodeType_0(), 1))) {
                    last;
                }
            }
            }
        }
        return $node;
    }
    method getTextNodeValue_1($node is copy) {
        $jci_DomNodeHelper or org::allbinary::data::tree::dom::DomNodeHelper.jclinit;
        my $nodeTextNode = $node.getFirstChild_0();
        if ((($nodeTextNode).defined)) {
            return $nodeTextNode.getNodeValue_0();
        } else {
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        }
    }
    method getTextNodeValue_2($nodeName is copy, $nodeList is copy) {
        $jci_DomNodeHelper or org::allbinary::data::tree::dom::DomNodeHelper.jclinit;
        my $node = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($nodeName, $nodeList);
        return JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($node);
    }
    method getTextNodesValue_1($node is copy) {
        $jci_DomNodeHelper or org::allbinary::data::tree::dom::DomNodeHelper.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $nodeList = $node.getChildNodes_0();
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $nodeTextNode = $nodeList.item_1($index);
            if ((JR.same($nodeTextNode.getNodeType_0(), JR.c('org::w3c::dom::Node').jsget_TEXT_NODE))) {
                if ((($nodeTextNode).defined)) {
                    $stringBuffer.append_1($nodeTextNode.getNodeValue_0());
                }
            }
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::data::tree::dom::DomNodeHelper', org::allbinary::data::tree::dom::DomNodeHelper);


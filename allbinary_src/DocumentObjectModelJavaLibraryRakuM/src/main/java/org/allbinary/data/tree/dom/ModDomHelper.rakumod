# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_ModDomHelper;

class org::allbinary::data::tree::dom::ModDomHelper is java::lang::Object {

    submethod TWEAK() { $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit; }

    method jclinit() {
        return if $jci_ModDomHelper;
        $jci_ModDomHelper = True;
    }

    method initFields_ModDomHelper() {
        self;
    }
    method jinit_ModDomHelper_0() {
        self.jinit_Object_0();
        self.initFields_ModDomHelper();
        self;
    }
    method createTextNode_3($document is copy, $name is copy, $text is copy) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        my $newValueNode = $document.createElement_1($name);
        my $newValueTextNode = $document.createTextNode_1($text);
        $newValueNode.appendChild_1($newValueTextNode);
        return $newValueNode;
    }
    method createValueNode_2($document is copy, $text is copy) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE, $text);
    }
    method createNameNode_2($document is copy, $text is copy) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, JR.c('org::allbinary::data::tree::dom::DomData').jsget_NAME, $text);
    }
    method createIndexNode_2($document is copy, $index is copy) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, JR.c('org::allbinary::data::tree::dom::DomData').jsget_INDEX, $index.toString_0());
    }
    multi method createNameValueNodes_4($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }, $elementName is copy where { !.defined || $_ ~~ Str }, $nameText is copy where { !.defined || $_ ~~ Str }, $valueText is copy where { !.defined || $_ ~~ Str }) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        my $newNode = $document.createElement_1($elementName);
        $newNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameNode_2($document, $nameText));
        $newNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createValueNode_2($document, $valueText));
        return $newNode;
    }
    multi method createNameValueNodes_3($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }, $elementNameAndNameText is copy where { !.defined || $_ ~~ Str }, $valueText is copy where { !.defined || $_ ~~ Str }) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        my $newNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_4($document, $elementNameAndNameText, $elementNameAndNameText, $valueText);
        return $newNode;
    }
    multi method createNameValueIndexNodes_4($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }, $elementNameAndNameText is copy where { !.defined || $_ ~~ Str }, Int $index is copy, $valueText is copy where { !.defined || $_ ~~ Str }) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        my $newNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $elementNameAndNameText, $valueText);
        $newNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createIndexNode_2($document, $index));
        return $newNode;
    }
    multi method createNameValueNodes_3($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }, $rootNode is copy where { !.defined || $_ ~~ Str }, $hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        my $node = $document.createElement_1($rootNode);
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $node, $hashMap);
    }
    multi method createNameValueNodes_3($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }, $node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }, $hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $keySet = $hashMap.keySet_0();
        my $keyArray = $keySet.toArray_0();
        my $size = $keyArray.elems;
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $objectKey = $keyArray[$i];
            my $name = $objectKey;
            my $anyType = $hashMap.get_1($objectKey);
            if ((!($anyType).defined)) {
                my $value = $stringUtil.jf_EMPTY_STRING;
                $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $name, $value));
            } elsif (JR.instanceOf($anyType, Str)) {
                my $value = $stringUtil.getNonNull_1($anyType);
                $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $name, $value));
            } elsif (JR.instanceOf($anyType, JR.c('java::util::HashMap'))) {
                $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $name, $hashMap));
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('HashMap value is the wrong instance and is: ') ~ JR.s(JR.c('org::allbinary::logic::java::anyType::clazz::ClassUtil').viewAll_2($anyType, JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE)))));
            }
        }
        }
        return $node;
    }
    multi method createNameValueNodes_4($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }, $rootNodeName is copy where { !.defined || $_ ~~ Str }, $duplicateNodeName is copy where { !.defined || $_ ~~ Str }, $valueVector is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $node = $document.createElement_1($rootNodeName);
        my $size = $valueVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $value = $stringUtil.getNonNull_1($valueVector.get_1($i));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $duplicateNodeName, $value));
        }
        }
        return $node;
    }
    multi method createNameValueIndexNodes_4($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }, $rootNodeName is copy where { !.defined || $_ ~~ Str }, $duplicateNodeName is copy where { !.defined || $_ ~~ Str }, $valueVector is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $node = $document.createElement_1($rootNodeName);
        my $size = $valueVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $value = $stringUtil.getNonNull_1($valueVector.get_1($index));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueIndexNodes_4($document, $duplicateNodeName, $index, $value));
        }
        }
        return $node;
    }
    multi method createNodeWithValueNodes_3($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }, $rootNode is copy where { !.defined || $_ ~~ Str }, $hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        my $node = $document.createElement_1($rootNode);
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, $node, $hashMap);
    }
    multi method createNodeWithValueNodes_3($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }, $node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }, $hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        $jci_ModDomHelper or org::allbinary::data::tree::dom::ModDomHelper.jclinit;
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $keySet = $hashMap.keySet_0();
        my $keyArray = $keySet.toArray_0();
        my $size = $keyArray.elems;
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $name = $keyArray[$i];
            my $anyType = $hashMap.get_1($name);
            my $value = $stringUtil.getNonNull_1($anyType);
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, $name, $value));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::data::tree::dom::ModDomHelper', org::allbinary::data::tree::dom::ModDomHelper);


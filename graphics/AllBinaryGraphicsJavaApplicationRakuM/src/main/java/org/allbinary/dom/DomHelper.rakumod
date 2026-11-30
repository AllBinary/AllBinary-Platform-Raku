# Generated Code Do Not Modify
# package org.allbinary.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_DomHelper;
my $jsf_DomHelper__instance = Any;

class org::allbinary::dom::DomHelper is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_DomHelper or org::allbinary::dom::DomHelper.jclinit; }

    method jclinit() {
        return if $jci_DomHelper;
        $jci_DomHelper = True;
        $jsf_DomHelper__instance = JR.c('org::allbinary::dom::DomHelper').new.jinit_DomHelper_0();
    }
    method jsget_instance() is rw { $jci_DomHelper or org::allbinary::dom::DomHelper.jclinit; $jsf_DomHelper__instance }

    method initFields_DomHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_DomHelper or org::allbinary::dom::DomHelper.jclinit;
        return $jsf_DomHelper__instance;
    }
    method jinit_DomHelper_0() {
        self.jinit_Object_0();
        self.initFields_DomHelper();
        self;
    }
    method createDocument_0() {
        {
            my $factory = JR.c('javax::xml::parsers::DocumentBuilderFactory').newInstance_0();
            my $builder = $factory.newDocumentBuilder_0();
            my $document = $builder.newDocument_0();
            return $document;
            CATCH { default {
                my $jcaughtN68919 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68919, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68919;
            return Any;
                } else {
                    JR.throw($jcaughtN68919);
                }
            } }
        }
    }
    method createDocument_1($xmlFile is copy) {
        {
            my $factory = JR.c('javax::xml::parsers::DocumentBuilderFactory').newInstance_0();
            my $builder = $factory.newDocumentBuilder_0();
            my $document = $builder.parse_1($xmlFile);
            return $document;
            CATCH { default {
                my $jcaughtN69139 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69139, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69139;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69139);
                }
            } }
        }
    }
    method toString_1($document is copy) {
        {
            my $domSource = JR.c('javax::xml::transform::dom::DOMSource').new.jinit_DOMSource_1($document);
            my $byteArrayOutputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
            my $streamResult = JR.c('javax::xml::transform::stream::StreamResult').new.jinit_StreamResult_1($byteArrayOutputStream);
            my $copyTransformerFactory = JR.c('javax::xml::transform::TransformerFactory').newInstance_0();
            my $copyTransformer = $copyTransformerFactory.newTransformer_0();
            $copyTransformer.transform_2($domSource, $streamResult);
            return $byteArrayOutputStream.toString_0();
            CATCH { default {
                my $jcaughtN69406 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69406, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69406;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69406);
                }
            } }
        }
    }
    method save_2($file is copy, $document is copy) {
        {
            my $copyTransformerFactory = JR.c('javax::xml::transform::TransformerFactory').newInstance_0();
            my $copyTransformer = $copyTransformerFactory.newTransformer_0();
            my $domSource = JR.c('javax::xml::transform::dom::DOMSource').new.jinit_DOMSource_1($document);
            $file.createNewFile_0();
            my $streamResult = JR.c('javax::xml::transform::stream::StreamResult').new.jinit_StreamResult_1($file);
            $copyTransformer.transform_2($domSource, $streamResult);
            CATCH { default {
                my $jcaughtN69805 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69805, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69805;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69805);
                }
            } }
        }
    }
    method getChildNodeList_2($nodeName is copy, $nodeList is copy) {
        my $numberOfNodes = $nodeList.getLength_0();
        {
            my $index = 0;
            loop (; ($index < $numberOfNodes); JR.inc('INT', $index, 1)) {
            my $node = $nodeList.item_1($index);
            if (($node.getNodeName_0().compareTo_1($nodeName) == 0)) {
                return $node.getChildNodes_0();
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s($nodeName) ~ JR.s(' Node Not Found'))));
    }
    method getChildrenWithoutTextNodes_2($nodeName is copy, $nodeList is copy) {
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $childNodeList = self.getChildNodeList_2($nodeName, $nodeList);
        my $numberOfChildren = $childNodeList.getLength_0();
        {
            my $index = 0;
            loop (; ($index < $numberOfChildren); JR.inc('INT', $index, 1)) {
            my $node = $childNodeList.item_1($index);
            if ((!JR.same($node.getNodeType_0(), JR.c('org::w3c::dom::Node').jsget_TEXT_NODE))) {
                $list.add_1($node);
            }
        }
        }
        return $list;
    }
    method getWithoutTextNodes_1($nodeList is copy) {
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $numberOfChildren = $nodeList.getLength_0();
        {
            my $index = 0;
            loop (; ($index < $numberOfChildren); JR.inc('INT', $index, 1)) {
            my $node = $nodeList.item_1($index);
            if ((!JR.same($node.getNodeType_0(), JR.c('org::w3c::dom::Node').jsget_TEXT_NODE))) {
                $list.add_1($node);
            }
        }
        }
        return $list;
    }
    multi method searchNodeList_2($nodeName is copy where { !.defined || $_ ~~ Str }, $nodeList is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::NodeList')) }) {
        my $numberOfNodes = $nodeList.getLength_0();
        {
            my $index = 0;
            loop (; ($index < $numberOfNodes); JR.inc('INT', $index, 1)) {
            my $node = $nodeList.item_1($index);
            $!jf_logUtil.putF_3((JR.s('NodeName: ') ~ JR.str($node.getNodeName_0())), self, 'searchNodeList');
            if (($node.getNodeName_0().compareTo_1($nodeName) == 0)) {
                return $node;
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s($nodeName) ~ JR.s(' Node Not Found in search'))));
    }
    multi method searchNodeList_2($nodeName is copy where { !.defined || $_ ~~ Str }, $nodeList is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }) {
        my $numberOfNodes = $nodeList.size_0();
        {
            my $index = 0;
            loop (; ($index < $numberOfNodes); JR.inc('INT', $index, 1)) {
            my $node = $nodeList.get_1($index);
            $!jf_logUtil.putF_3((JR.s('NodeName: ') ~ JR.str($node.getNodeName_0())), self, 'searchNodeList');
            if (($node.getNodeName_0().compareTo_1($nodeName) == 0)) {
                return $node;
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s($nodeName) ~ JR.s(' Node Not Found in search'))));
    }
}


JR.register('org::allbinary::dom::DomHelper', org::allbinary::dom::DomHelper);


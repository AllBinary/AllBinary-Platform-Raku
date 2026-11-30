# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoDomNode;

class org::allbinary::logic::visual::transform::info::TransformInfoDomNode is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_transformInfoInterface is rw = Any;
    has $.jf_mappedName is rw = Any;

    submethod TWEAK() { $jci_TransformInfoDomNode or org::allbinary::logic::visual::transform::info::TransformInfoDomNode.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoDomNode;
        $jci_TransformInfoDomNode = True;
    }

    method initFields_TransformInfoDomNode() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_TransformInfoDomNode_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_TransformInfoDomNode();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Constructing TransformInfo From TransformInfoDomNode: ') ~ JR.str($node.getNodeName_0())), self, 'TransformInfoDomNode(Node node)');
        }
        my $transformInfoData = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0();
        my $attributes = $node.getAttributes_0();
        my $attrNode = $attributes.getNamedItem_1($transformInfoData.jf_NAME);
        my $name = $attrNode.getValue_0();
        my $nodeList = $node.getChildNodes_0();
        if (($nodeList.getLength_0() > 1)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Constructing Complete TransformInfo Node For: ');
                $stringBuffer.append_1($name);
                $stringBuffer.append_1(' with ');
                $stringBuffer.appendint_1(JR.d2i($nodeList.getLength_0()));
                $stringBuffer.append_1(' children');
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'TransformInfoObjectConfigComponent(Node node)');
            }
            my $objectFileNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($transformInfoData.jf_OBJECTFILENAME, $nodeList);
            my $objectFileName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($objectFileNameNode);
            my $objectConfigFileNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($transformInfoData.jf_OBJECTCONFIGFILENAME, $nodeList);
            my $objectConfigFileName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($objectConfigFileNameNode);
            my $templateFileNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($transformInfoData.jf_TEMPLATEFILENAME, $nodeList);
            my $templateFileName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($templateFileNameNode);
            my $dataFileNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($transformInfoData.jf_DATAFILENAME, $nodeList);
            my $dataFileName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($dataFileNameNode);
            $!jf_transformInfoInterface = JR.c('org::allbinary::logic::visual::transform::info::TransformInfo').new.jinit_TransformInfo_5($name, $objectFileName, $objectConfigFileName, $templateFileName, $dataFileName);
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Constructing Partial TransformInfo Node For: ');
                $stringBuffer.append_1($name);
                $stringBuffer.append_1(' with ');
                $stringBuffer.appendint_1(JR.d2i($nodeList.getLength_0()));
                $stringBuffer.append_1(' children');
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'TransformInfoObjectConfigComponent(Node node)');
            }
            $!jf_transformInfoInterface = JR.c('org::allbinary::logic::visual::transform::info::TransformInfo').new.jinit_TransformInfo_1($name);
        }
        my $templateAttrNode = $attributes.getNamedItem_1($transformInfoData.jf_MAPPED);
        if ((($templateAttrNode).defined)) {
            $!jf_mappedName = $templateAttrNode.getValue_0();
        } else {
            $!jf_mappedName = self.getTransformInfoInterface_0().getName_0();
        }
        self;
    }
    multi method jinit_TransformInfoDomNode_1($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }) {
        self.jinit_Object_0();
        self.initFields_TransformInfoDomNode();
        $!jf_transformInfoInterface = $transformInfoInterface;
        $!jf_mappedName = $transformInfoInterface.getName_0();
        self;
    }
    multi method jinit_TransformInfoDomNode_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $mappedName is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_TransformInfoDomNode();
        $!jf_transformInfoInterface = $transformInfoInterface;
        $!jf_mappedName = $mappedName;
        self;
    }
    multi method jinit_TransformInfoDomNode_2($name is copy where { !.defined || $_ ~~ Str }, $mappedName is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_TransformInfoDomNode();
        $!jf_transformInfoInterface = JR.c('org::allbinary::logic::visual::transform::info::TransformInfo').new.jinit_TransformInfo_1($name);
        $!jf_mappedName = $mappedName;
        self;
    }
    method getTransformInfoInterface_0() {
        return $!jf_transformInfoInterface;
    }
    method getMappedName_0() {
        return $!jf_mappedName;
    }
    method getReplaceKey_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1("<transform:component name=\"");
        $stringBuffer.append_1('body');
        $stringBuffer.append_1("\"/>");
        my $key = $stringBuffer.toString_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Component Key: ') ~ JR.s($key)), self, 'getReplaceKey()');
        }
        return $key;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoDomNode', org::allbinary::logic::visual::transform::info::TransformInfoDomNode);


# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface;
my $jci_TransformInfoObjectConfig;

class org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig is java::lang::Object does org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_ownerTransformInfoInterface is rw = Any;
    has $.jf_document is rw = Any;
    has $.jf_outputTypeName is rw = Any;

    submethod TWEAK() { $jci_TransformInfoObjectConfig or org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoObjectConfig;
        $jci_TransformInfoObjectConfig = True;
    }

    method initFields_TransformInfoObjectConfig() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_TransformInfoObjectConfig_1($transformInfoInterface is copy) {
        self.jinit_Object_0();
        self.initFields_TransformInfoObjectConfig();
        $!jf_ownerTransformInfoInterface = $transformInfoInterface;
        self.createDocument_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('TransformInfo: ');
            if ((($!jf_ownerTransformInfoInterface).defined)) {
                $stringBuffer.append_1($!jf_ownerTransformInfoInterface.getName_0());
            } else {
                $stringBuffer.append_1('No Owner!?#@');
            }
            $stringBuffer.append_1("\nConstructed with document: ");
            $stringBuffer.append_1(self.toString_0());
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'Constructor(TransformInfoInterface)');
        }
        self;
    }
    method jinit_TransformInfoObjectConfig_2($transformInfoInterface is copy, $document is copy) {
        self.jinit_Object_0();
        self.initFields_TransformInfoObjectConfig();
        $!jf_ownerTransformInfoInterface = $transformInfoInterface;
        $!jf_document = $document;
        my $node = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::logic::io::OutputTypeData').getInstance_0().jf_NAME, self.getRootNode_0().getChildNodes_0());
        if ((($node).defined)) {
            self.setOutputTypeName_1(JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($node));
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('TransformInfo: ');
            if ((($!jf_ownerTransformInfoInterface).defined)) {
                $stringBuffer.append_1($!jf_ownerTransformInfoInterface.getName_0());
            } else {
                $stringBuffer.append_1('No Owner!?#@');
            }
            $stringBuffer.append_1("\nConstructed with document: ");
            $stringBuffer.append_1(self.toString_0());
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'Constructor(TransformInfoInterface, Document)');
        }
        self;
    }
    method jinit_TransformInfoObjectConfig_3($transformInfoInterface is copy, $name is copy, $type is copy) {
        self.jinit_Object_0();
        self.initFields_TransformInfoObjectConfig();
        $!jf_ownerTransformInfoInterface = $transformInfoInterface;
        self.createDocument_0();
        my $configNameAttr = $!jf_document.createAttribute_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_NAME);
        $configNameAttr.setValue_1($name);
        my $objectConfigNode = $!jf_document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_NAME).item_1(0);
        $objectConfigNode.appendChild_1($configNameAttr);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('TransformInfo: ');
            if ((($!jf_ownerTransformInfoInterface).defined)) {
                $stringBuffer.append_1($!jf_ownerTransformInfoInterface.getName_0());
            } else {
                $stringBuffer.append_1('No Owner!?#@');
            }
            $stringBuffer.append_1("\nConstructed with document: ");
            $stringBuffer.append_1(self.toString_0());
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'Constructor(TransformInfoInterface, name, type)');
        }
        self;
    }
    method createDocument_0() {
        $!jf_document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
        my $objectConfigNode = $!jf_document.createElement_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_NAME);
        $!jf_document.appendChild_1($objectConfigNode);
    }
    method getTransformInfoInterface_0() {
        return $!jf_ownerTransformInfoInterface;
    }
    method toXmlDoc_0() {
        return $!jf_document;
    }
    method setDocument_1($document is copy) {
        $!jf_document = $document;
    }
    method containsView_1($transformInfoInterface is copy) {
        my $objectConfigNode = $!jf_document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_NAME).item_1(0);
        my $viewNodeList = $objectConfigNode.getChildNodes_0();
        my $numberOfViews = $viewNodeList.getLength_0();
        {
            my $index = 0;
            loop (; ($index < $numberOfViews); JR.inc('INT', $index, 1)) {
            my $viewNode = $viewNodeList.item_1($index);
            my $viewAttributes = $viewNode.getAttributes_0();
            my $attrNode = $viewAttributes.getNamedItem_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME);
            if (($transformInfoInterface.getName_0().compareTo_1($attrNode.getValue_0()) == 0)) {
                return True;
            }
        }
        }
        return False;
    }
    method getTemplateAttributes_0() {
        my $componentNode = $!jf_document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_NAME).item_1(0);
        return $componentNode.getAttributes_0();
    }
    method getName_0() {
        my $attrNode = self.getTemplateAttributes_0().getNamedItem_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_NAME);
        return $attrNode.getValue_0();
    }
    method setName_1($name is copy) {
        my $attrNode = self.getTemplateAttributes_0().getNamedItem_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_NAME);
        $attrNode.setValue_1($name);
    }
    method getNodeVector_1($nodeName is copy) {
        my $componentsNodeList = $!jf_document.getElementsByTagName_1($nodeName);
        if (((($componentsNodeList).defined) && ($componentsNodeList.getLength_0() > 0))) {
            my $viewNodeVector = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodes_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME, $componentsNodeList.item_1(0).getChildNodes_0());
            my $numberOfViews = $viewNodeVector.size_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Number Of ');
                $stringBuffer.append_1($nodeName);
                $stringBuffer.append_1(' Nodes: ');
                $stringBuffer.appendint_1($numberOfViews);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'getNodeVector(nodename)');
            }
            return $viewNodeVector;
        }
        return JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method getTransformDomNodes_1($nodeName is copy) {
        my $viewVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $viewNodeVector = self.getNodeVector_1($nodeName);
        my $size = $viewNodeVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $viewNode = $viewNodeVector.get_1($index);
            $viewVector.add_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoDomNode').new.jinit_TransformInfoDomNode_1($viewNode));
        }
        }
        return $viewVector;
    }
    method getTransforms_1($nodeName is copy) {
        my $viewVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $viewNodeVector = self.getNodeVector_1($nodeName);
        my $size = $viewNodeVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $viewNode = $viewNodeVector.get_1($index);
            $viewVector.add_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoDomNode').new.jinit_TransformInfoDomNode_1($viewNode).getTransformInfoInterface_0());
        }
        }
        return $viewVector;
    }
    method getTransformsGroup_1($group is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Started: ') ~ JR.s($group)), self, 'getTransformsGroup()');
        }
        my $viewVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $GROUP = JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_GROUP;
        my $componentsNodeList = $!jf_document.getElementsByTagName_1($GROUP);
        if (((($componentsNodeList).defined) && ($componentsNodeList.getLength_0() > 0))) {
            my $componentsNode = $componentsNodeList.item_1(0);
            my $length = $componentsNodeList.getLength_0();
            {
                my $index = 0;
                loop (; ($index < $length); JR.inc('INT', $index, 1)) {
                my $node = $componentsNodeList.item_1($index);
                my $attributes = $node.getAttributes_0();
                my $attrNode = $attributes.getNamedItem_1($GROUP);
                my $value = $attrNode.getValue_0();
                if (($value.compareTo_1($group) == 0)) {
                    $componentsNode = $node;
                    last;
                }
            }
            }
            my $viewNodeVector = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodes_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME, $componentsNode.getChildNodes_0());
            my $numberOfViews = $viewNodeVector.size_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Number Of Nodes: ') ~ JR.str($numberOfViews)), self, 'getTransformsGroup()');
            }
            my $size = $viewNodeVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $viewNode = $viewNodeVector.get_1($index);
                $viewVector.add_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoDomNode').new.jinit_TransformInfoDomNode_1($viewNode));
            }
            }
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                if ((!($componentsNodeList).defined)) {
                    $!jf_logUtil.putF_3('Number Of Nodes: NULL', self, 'getTransformsGroup()');
                } else {
                    $!jf_logUtil.putF_3('Number Of Nodes: 0', self, 'getTransformsGroup()');
                }
            }
        }
        return $viewVector;
    }
    method getTransformDomNodes_0() {
        return self.getTransformDomNodes_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_GROUP);
    }
    method getTransforms_0() {
        return self.getTransforms_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_NAME);
    }
    method getGroupTransforms_0() {
        return self.getTransforms_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_GROUP);
    }
    method getParentTransforms_0() {
        return self.getTransforms_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_PARENT);
    }
    method getRootNode_0() {
        return $!jf_document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_NAME).item_1(0);
    }
    method setOutputTypeName_1($outputTypeName is copy) {
        $!jf_outputTypeName = $outputTypeName;
    }
    method getOutputTypeName_0() {
        return $!jf_outputTypeName;
    }
    method getInputOutputTypeName_0() {
        my $node = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0().jf_NAME, self.getRootNode_0().getChildNodes_0());
        return JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($node);
    }
    method getInputOutputTypeFile_0() {
        my $node = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0().jf_FILE, self.getRootNode_0().getChildNodes_0());
        return JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($node);
    }
    method getImportUriPath_0() {
        my $node = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::transform::template::XslData').getInstance_0().jf_ROOT_IMPORT_URI, self.getRootNode_0().getChildNodes_0());
        return JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($node);
    }
    method toString_0() {
        {
            if ((($!jf_document).defined)) {
                return JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($!jf_document);
            } else {
                return Any;
            }
            CATCH { default {
                my $jcaughtN77946 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77946, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77946;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.putF_3('DOM Document error', self, $!jf_commonStrings.jf_TOSTRING);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN77946);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig', org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig);


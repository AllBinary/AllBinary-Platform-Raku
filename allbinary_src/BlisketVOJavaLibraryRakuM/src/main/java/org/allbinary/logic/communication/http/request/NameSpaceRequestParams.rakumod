# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::http::request::RequestParams;
my $jci_NameSpaceRequestParams;

class org::allbinary::logic::communication::http::request::NameSpaceRequestParams is org::allbinary::logic::communication::http::request::RequestParams {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NameSpaceRequestParams or org::allbinary::logic::communication::http::request::NameSpaceRequestParams.jclinit; }

    method jclinit() {
        return if $jci_NameSpaceRequestParams;
        $jci_NameSpaceRequestParams = True;
        org::allbinary::logic::communication::http::request::RequestParams.jclinit;
    }

    method initFields_NameSpaceRequestParams() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NameSpaceRequestParams_0() {
        self.jinit_RequestParams_0();
        self.initFields_NameSpaceRequestParams();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3('Constructing empty', self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    multi method jinit_NameSpaceRequestParams_1($httpServletRequest is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        self.jinit_RequestParams_1($httpServletRequest);
        self.initFields_NameSpaceRequestParams();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3('Constructing from HttpServletRequest', self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    multi method jinit_NameSpaceRequestParams_1($pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        self.jinit_RequestParams_1($pageContext);
        self.initFields_NameSpaceRequestParams();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3('Constructing from PageContext', self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method createPackageNode_3($document is copy, $packageName is copy, $packagePropertiesHashMap is copy) {
        my $node = $document.createElement_1($packageName);
        my $propertyKeySet = $packagePropertiesHashMap.keySet_0();
        my $propertyKeySetArray = $propertyKeySet.toArray_0();
        my $size = $propertyKeySetArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $propertyName = $propertyKeySetArray[$index];
            my $propertyValue = $packagePropertiesHashMap.get_1($propertyName);
            my $propertyNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, $propertyName, $propertyValue);
            $node.appendChild_1($propertyNode);
        }
        }
        return $node;
    }
    method createPackageMultiNode_4($document is copy, $nameSpaceRequestParam is copy, $packageName is copy, $packagePropertiesHashMap is copy) {
        my $beginIndex = $packageName.indexOf_1(91);
        my $indexValue = $packageName.substring_2(JR.i32($beginIndex + 1), JR.i32($packageName.length_0() - 1));
        my $multiElementPackage = $packageName.substring_2(0, $beginIndex);
        my $selectedValue = $nameSpaceRequestParam.getValue_0();
        my $propertyValue = $packagePropertiesHashMap.get_1(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE);
        if (($propertyValue.compareTo_1(JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData').jsget_VALUE) != 0)) {
            $selectedValue = $propertyValue;
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s((JR.s("\nAppending Multinode Element: ") ~ JR.s($multiElementPackage))) ~ JR.s('['))) ~ JR.s($indexValue))) ~ JR.s('] '))) ~ JR.s($selectedValue)), self, 'createPackageMultiNode');
        }
        my $nextNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $multiElementPackage, $selectedValue);
        my $indexNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, JR.c('org::allbinary::data::tree::dom::DomData').jsget_INDEX, $indexValue);
        $nextNode.appendChild_1($indexNode);
        return $nextNode;
    }
    method getRootNode_3($rootElementPackage is copy, $packagePropertiesHashMap is copy, $document is copy) {
        my $rootNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2($rootElementPackage, $document.getChildNodes_0());
        if ((!($rootNode).defined)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s("\nAppending Document Root: ") ~ JR.s("\nElementName: "))) ~ JR.s($rootElementPackage))) ~ JR.s("\nProperties: "))) ~ JR.s($packagePropertiesHashMap.toString_0())), self, 'getRootNode');
            }
            my $node = self.createPackageNode_3($document, $rootElementPackage, $packagePropertiesHashMap);
            $document.appendChild_1($node);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                $!jf_logUtil.putF_3((JR.s("\nAppended Document Created: ") ~ JR.s(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document))), self, 'getRootNode');
            }
            return $node;
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                $!jf_logUtil.putF_3("\nUsing Existing Root Node", self, 'getRootNode');
            }
            return $rootNode;
        }
    }
    method addNewProperties_3($document is copy, $node is copy, $nextPackagePropertiesHashMap is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1("\nAdding Any New Properties: ").append_1($nextPackagePropertiesHashMap.toString_0()).append_1("\nto node: ").append_1($node.getNodeName_0()).toString_0(), self, 'addNewProperties');
        }
        my $propertyNameSet = $nextPackagePropertiesHashMap.keySet_0();
        my $propertyNameSetArray = $propertyNameSet.toArray_0();
        my $size = $propertyNameSetArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $nextPropertyName = $propertyNameSetArray[$index];
            my $propertyValue = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getNonNull_1($nextPackagePropertiesHashMap.get_1($nextPropertyName));
            my $valueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2($nextPropertyName, $node.getChildNodes_0());
            if ((($valueNode).defined)) {
                my $existingElementNodeTextNodeValue = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($valueNode);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                    $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s("\nIf property: \"") ~ JR.s($nextPropertyName))) ~ JR.s(" is the same as:\n"))) ~ JR.s('Node: '))) ~ JR.str($node.getNodeName_0()))) ~ JR.s(' then: '))) ~ JR.s($propertyValue))) ~ JR.s('=='))) ~ JR.s($existingElementNodeTextNodeValue)), self, 'addNewProperties');
                }
                if (($propertyValue.compareTo_1($existingElementNodeTextNodeValue) != 0)) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                        $!jf_logUtil.putF_3('At least one Property from NameSpaceRequest Package was different from Node', self, 'addNewProperties');
                    }
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Property Modifications Should Not Occur'));
                }
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                    $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Adding a new Property: ') ~ JR.s($nextPropertyName))) ~ JR.s('='))) ~ JR.s($propertyValue)), self, 'addNewProperties');
                }
                my $newPropertyNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, $nextPropertyName, $propertyValue);
                $node.appendChild_1($newPropertyNode);
            }
        }
        }
        return $node;
    }
    method isElementValueTextNodeEqual_2($nextPackagePropertiesHashMap is copy, $node is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3((JR.s((JR.s((JR.s("\nComparing the value property in: ") ~ JR.s($nextPackagePropertiesHashMap.toString_0()))) ~ JR.s("\nto node child leaves of node: "))) ~ JR.str($node.getNodeName_0())), self, 'isElementValueTextNodeEqual');
        }
        my $propertyValue = $nextPackagePropertiesHashMap.get_1(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE);
        my $valueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE, $node.getChildNodes_0());
        if ((($valueNode).defined)) {
            my $existingElementNodeTextNodeValue = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($valueNode);
            if (($propertyValue.compareTo_1($existingElementNodeTextNodeValue) == 0)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                    $!jf_logUtil.putF_3('Value Node is the same', self, 'isElementValueTextNodeEqual');
                }
                return True;
            }
        } else {
            return True;
        }
        return False;
    }
    method isElementValueTextNodeUnique_2($nextPackagePropertiesHashMap is copy, $elementNodeVector is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3((JR.s((JR.s("\nComparing Properties of: ") ~ JR.str($elementNodeVector.size_0()))) ~ JR.s(' Nodes')), self, 'isElementValueTextNodeUnique');
        }
        my $size = $elementNodeVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $existingElementNode = $elementNodeVector.get_1($index);
            if (self.isElementValueTextNodeEqual_2($nextPackagePropertiesHashMap, $existingElementNode)) {
                return $index;
            }
        }
        }
        return JR.i32(-1);
    }
    method addChildren_3($document is copy, $rootNode is copy, $nameSpaceRequestParam is copy) {
        my $node = $rootNode;
        my $packageVector = $nameSpaceRequestParam.getPackages_0();
        my $size = $packageVector.size_0();
        {
            my $index = 1;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $nextPackageName = $packageVector.get_1($index);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1("\nTrying to Add Child to Node: ").append_1($node.getNodeName_0()).append_1("\nwith new PackageName: ").append_1($nextPackageName).toString_0(), self, 'addChildren');
            }
            my $nextPackagePropertiesHashMap = $nameSpaceRequestParam.getPackageProperties_1($index);
            my $elementNodeVector = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodesNoThrow_2($nextPackageName, $node.getChildNodes_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                $!jf_logUtil.putF_3((JR.s((JR.s("\nDocument Contains ") ~ JR.str($elementNodeVector.size_0()))) ~ JR.s(' Node(s) With Same Name')), self, 'addChildren');
            }
            my $isElementValueTextNodeUniqueIndex = self.isElementValueTextNodeUnique_2($nextPackagePropertiesHashMap, $elementNodeVector);
            if ((((($elementNodeVector.size_0() == 0) || ($isElementValueTextNodeUniqueIndex == JR.i32(-1)))) && (!$nextPackageName.endsWith_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_BRACKET_CLOSE)))) {
                my $nextNode = self.createPackageNode_3($document, $nextPackageName, $nextPackagePropertiesHashMap);
                $node.appendChild_1($nextNode);
                $node = $nextNode;
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                    $!jf_logUtil.putF_3((JR.s("\nAppended Package: ") ~ JR.str($node.getNodeName_0())), self, 'addChildren');
                    $!jf_logUtil.putF_3((JR.s("\nAppended Document Created: ") ~ JR.s(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document))), self, 'addChildren');
                }
            } elsif ($nextPackageName.endsWith_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_BRACKET_CLOSE)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                    $!jf_logUtil.putF_3('Package is MultiNode: just append', self, 'addChildren');
                }
                my $nextNode = self.createPackageMultiNode_4($document, $nameSpaceRequestParam, $nextPackageName, $nextPackagePropertiesHashMap);
                $node.appendChild_1($nextNode);
                $node = $nextNode;
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                    $!jf_logUtil.putF_3((JR.s("\nAppended Multinode Element: ") ~ JR.s(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document))), self, 'addChildren');
                }
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                    $!jf_logUtil.putF_3('Value Node already exists: Now compare (properties to leaf nodes)', self, 'addChildren');
                }
                my $nodeNameDuplicateNode = $elementNodeVector.get_1($isElementValueTextNodeUniqueIndex);
                $node = self.addNewProperties_3($document, $nodeNameDuplicateNode, $nextPackagePropertiesHashMap);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                    $!jf_logUtil.putF_3("\nDuplicate Node Found: Moving to next child ^", self, 'addChildre');
                }
            }
        }
        }
        return $document;
    }
    method addNameSpace_3($key is copy, $value is copy, $document is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('NameSpace key: ').append_1($key).append_1(' Value: ').append_1($value).toString_0(), self, 'addNameSpace');
        }
        my $nameSpaceRequestParam = JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParam').new.jinit_NameSpaceRequestParam_2($key, $value);
        my $packageVector = $nameSpaceRequestParam.getPackages_0();
        my $size = $packageVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $packageName = $packageVector.get_1($index);
            my $packagePropertiesHashMap = $nameSpaceRequestParam.getPackageProperties_1($packageVector.indexOf_1($packageName));
            my $rootNode = self.getRootNode_3($packageName, $packagePropertiesHashMap, $document);
            if (($index < JR.i32($size - 1))) {
                return self.addChildren_3($document, $rootNode, $nameSpaceRequestParam);
            }
        }
        }
        return $document;
    }
    method toHashMap_0() {
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $keys = self.getMap_0().keySet_0();
        my $keyArray = $keys.toArray_0();
        my $keySize = $keyArray.elems;
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3((JR.s('NameSpace Request Size: ') ~ JR.str($keys.size_0())), self, 'toHashMap');
        }
        {
            my $i = 0;
            loop (; ($i < $keySize); JR.inc('INT', $i, 1)) {
            my $key = $keyArray[$i];
            my $anyType = self.getMap_0().get_1($key);
            my $className = JR.getClass($anyType).getName_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                $!jf_logUtil.putF_3((JR.s('Request Param Class: ') ~ JR.s($className)), self, 'toHashMap');
            }
            if (JR.instanceOf(self.getMap_0().get_1($key), Str)) {
                my $value = self.getMap_0().get_1($key);
                if (($key.indexOf_1(JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData').jsget_NAME) < 0)) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Not NameSpace key: ') ~ JR.s($key))) ~ JR.s(' Value: '))) ~ JR.s($value)), self, 'toHashMap()');
                    }
                    $hashMap.put_2(JR.newString($key), JR.newString($value));
                } else {
                    $document = self.addNameSpace_3(JR.newString($key), JR.newString($value), $document);
                }
            } elsif (JR.instanceOf(self.getMap_0().get_1($key), Positional)) {
                my $values = self.getMap_0().get_1($key);
                if (($key.indexOf_1(JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData').jsget_NAME) < 0)) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Not NameSpace key: ') ~ JR.s($key))) ~ JR.s(' Value: '))) ~ JR.s($values[0])), self, 'toHashMap()');
                    }
                    $hashMap.put_2(JR.newString($key), JR.newString($values[0]));
                } else {
                    $document = self.addNameSpace_3(JR.newString($key), JR.newString($values[0]), $document);
                }
            }
        }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s((JR.s('NameSpaceRequestParams: ') ~ JR.s(self.getMap_0().toString_0()))) ~ JR.s("\ntoHashMap(): "))) ~ JR.s($hashMap.toString_0()))) ~ JR.s("\nDocument Created: "))) ~ JR.s(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document))), self, 'toHashMap()');
        }
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData').jsget_DOCUMENT, $document);
        return $hashMap;
    }
}


JR.register('org::allbinary::logic::communication::http::request::NameSpaceRequestParams', org::allbinary::logic::communication::http::request::NameSpaceRequestParams);


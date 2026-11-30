# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_CssPropertyValues;

class org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValues is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_propertyValueVector is rw = Any;

    submethod TWEAK() { $jci_CssPropertyValues or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValues.jclinit; }

    method jclinit() {
        return if $jci_CssPropertyValues;
        $jci_CssPropertyValues = True;
    }

    method initFields_CssPropertyValues() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CssPropertyValues_0() {
        self.jinit_Object_0();
        self.initFields_CssPropertyValues();
        $!jf_propertyValueVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_CssPropertyValues_1($node is copy) {
        self.jinit_Object_0();
        self.initFields_CssPropertyValues();
        my $indexPropertyValueHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $!jf_propertyValueVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $cssPropertyNodeVector = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodes_2(JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData').getInstance_0().jf_NAME, $node.getChildNodes_0());
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_STYLE)) {
            $!jf_logUtil.putF_3((JR.s('Number Of Properties: ') ~ JR.str($cssPropertyNodeVector.size_0())), self, 'CssProperties()');
        }
        my $size = $cssPropertyNodeVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $cssPropertyValueNode = $cssPropertyNodeVector.get_1($index);
            my $valueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE, $cssPropertyValueNode.getChildNodes_0());
            my $propertyValue = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($valueNode);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_STYLE)) {
                $!jf_logUtil.putF_3((JR.s('Property Value: ') ~ JR.s($propertyValue)), self, 'CssProperties()');
            }
            my $indexNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::data::tree::dom::DomData').jsget_INDEX, $cssPropertyValueNode.getChildNodes_0());
            my $indexValue = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($indexNode);
            $indexPropertyValueHashMap.put_2($indexValue, $propertyValue);
        }
        }
        my $size2 = $indexPropertyValueHashMap.keySet_0().size_0();
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            my $indexInt = $index;
            my $propertyValue = $indexPropertyValueHashMap.get_1($indexInt.toString_0());
            $!jf_propertyValueVector.add_1($propertyValue);
        }
        }
        self;
    }
    method toHashMap_0() {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $cssPropertyValueData = JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData').getInstance_0();
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $size = $!jf_propertyValueVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $value = $!jf_propertyValueVector.get_1($index);
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1($cssPropertyValueData.jf_NAME);
            $stringBuffer.append_1($commonSeps.jf_BRACKET_OPEN);
            $stringBuffer.appendint_1($index);
            $stringBuffer.append_1($commonSeps.jf_BRACKET_CLOSE);
            $hashMap.put_2($stringBuffer.toString_0(), $value);
            JR.inc('INT', $index, 1);
        }
        }
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $hashMap = self.toHashMap_0();
            $!jf_logUtil.putF_3((JR.s('CssPropertyValues HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toXmlNode()');
        }
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueIndexNodes_4($document, JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData').getInstance_0().jf_VALUES, JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData').getInstance_0().jf_NAME, $!jf_propertyValueVector);
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValues', org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValues);


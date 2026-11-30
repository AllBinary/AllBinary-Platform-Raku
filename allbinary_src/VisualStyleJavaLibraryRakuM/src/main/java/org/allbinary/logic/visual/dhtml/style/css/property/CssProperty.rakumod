# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_CssProperty;

class org::allbinary::logic::visual::dhtml::style::css::property::CssProperty is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_propertyName is rw = Any;
    has $.jf_cssPropertyValues is rw = Any;

    submethod TWEAK() { $jci_CssProperty or org::allbinary::logic::visual::dhtml::style::css::property::CssProperty.jclinit; }

    method jclinit() {
        return if $jci_CssProperty;
        $jci_CssProperty = True;
    }

    method initFields_CssProperty() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_CssProperty_1($name is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_CssProperty();
        $!jf_propertyName = $name;
        $!jf_cssPropertyValues = JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValues').new.jinit_CssPropertyValues_0();
        self;
    }
    multi method jinit_CssProperty_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_CssProperty();
        my $propertyNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE, $node.getChildNodes_0());
        $!jf_propertyName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($propertyNode);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_STYLE)) {
            $!jf_logUtil.putF_3((JR.s('Name: ') ~ JR.s(self.getName_0())), self, 'CssProperty()');
        }
        my $propertyValuesNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData').getInstance_0().jf_VALUES, $node.getChildNodes_0());
        $!jf_cssPropertyValues = JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValues').new.jinit_CssPropertyValues_1($propertyValuesNode);
        self;
    }
    method getName_0() {
        return $!jf_propertyName;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData').getInstance_0().jf_NAME, $!jf_propertyName);
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = self.toHashMap_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('CssView HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toXmlNode()');
        }
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData').getInstance_0().jf_NAME, $!jf_propertyName);
        $node.appendChild_1($!jf_cssPropertyValues.toXmlNode_1($document));
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::property::CssProperty', org::allbinary::logic::visual::dhtml::style::css::property::CssProperty);


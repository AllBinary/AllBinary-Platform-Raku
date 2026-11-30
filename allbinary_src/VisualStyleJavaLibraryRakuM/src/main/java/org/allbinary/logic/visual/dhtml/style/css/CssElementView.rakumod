# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_CssElementView;

class org::allbinary::logic::visual::dhtml::style::css::CssElementView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_TITLE is rw = Any;
    has $.jf_DESCRIPTION is rw = Any;
    has $.jf_value is rw = Any;
    has $.jf_title is rw = Any;
    has $.jf_description is rw = Any;
    has $.jf_cssElementVector is rw = Any;
    has $.jf_cssPropertyVector is rw = Any;

    submethod TWEAK() { $jci_CssElementView or org::allbinary::logic::visual::dhtml::style::css::CssElementView.jclinit; }

    method jclinit() {
        return if $jci_CssElementView;
        $jci_CssElementView = True;
    }

    method initFields_CssElementView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_TITLE = 'title';
        $!jf_DESCRIPTION = 'description';
        self;
    }
    method jinit_CssElementView_0() {
        self.jinit_Object_0();
        self.initFields_CssElementView();
        $!jf_cssPropertyVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_title = $stringUtil.jf_EMPTY_STRING;
        $!jf_description = $stringUtil.jf_EMPTY_STRING;
        $!jf_value = $stringUtil.jf_EMPTY_STRING;
        self;
    }
    method jinit_CssElementView_1($node is copy) {
        self.jinit_Object_0();
        self.initFields_CssElementView();
        {
            my $valueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE, $node.getChildNodes_0());
            $!jf_value = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($valueNode);
            my $titleValueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2($!jf_TITLE, $node.getChildNodes_0());
            if ((($titleValueNode).defined)) {
                $!jf_title = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($titleValueNode);
            } else {
                my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
                $!jf_title = $stringUtil.jf_EMPTY_STRING;
            }
            my $descriptionValueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2($!jf_DESCRIPTION, $node.getChildNodes_0());
            if ((($descriptionValueNode).defined)) {
                $!jf_description = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($descriptionValueNode);
            } else {
                $!jf_description = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Value: ').append_1($!jf_value).append_1("\nTitle: ").append_1($!jf_title).append_1("\nDescription: ").append_1($!jf_description).toString_0(), self, $!jf_commonStrings.jf_CONSTRUCTOR);
            }
            my $cssElementStyleNodeVector = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodes_2(JR.c('org::allbinary::logic::visual::dhtml::style::css::CssElementData').getInstance_0().jf_NAME, $node.getChildNodes_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Child Css Elements: ') ~ JR.str($cssElementStyleNodeVector.size_0())), self, 'CssElementView()');
            }
            $!jf_cssElementVector = JR.c('org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory').getInstance_1($cssElementStyleNodeVector);
            my $nodeList = $node.getChildNodes_0();
            $!jf_cssPropertyVector = JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertiesValidationFactory').getInstance_1($nodeList);
            CATCH { default {
                my $jcaughtN71075 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71075, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71075;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Value: ').append_1($!jf_value).append_1("\nTitle: ").append_1($!jf_title).append_1("\nDescription: ").append_1($!jf_description).toString_0(), self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('CssElementView'));
                } else {
                    JR.throw($jcaughtN71075);
                }
            } }
        }
        self;
    }
    method getValue_0() {
        return $!jf_value;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE, $!jf_value);
        $hashMap.put_2($!jf_TITLE, $!jf_title);
        $hashMap.put_2($!jf_DESCRIPTION, $!jf_description);
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = self.toHashMap_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('CssView HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toXmlNode');
        }
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::logic::visual::dhtml::style::css::CssElementData').getInstance_0().jf_NAME, $hashMap);
        my $size = $!jf_cssPropertyVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $cssPropertyDomNodeInterface = $!jf_cssPropertyVector.get_1($index);
            $node.appendChild_1($cssPropertyDomNodeInterface.toXmlNode_1($document));
        }
        }
        my $size2 = $!jf_cssElementVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            my $cssElementDomNodeInterface = $!jf_cssElementVector.get_1($index);
            $node.appendChild_1($cssElementDomNodeInterface.toXmlNode_1($document));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::CssElementView', org::allbinary::logic::visual::dhtml::style::css::CssElementView);


# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style
use v6.d;
need JR;
need java::lang::Object;
my $jci_StylesValidationFactory;
my $jsf_StylesValidationFactory__instance = Any;

class org::allbinary::logic::visual::dhtml::style::StylesValidationFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_StylesValidationFactory or org::allbinary::logic::visual::dhtml::style::StylesValidationFactory.jclinit; }

    method jclinit() {
        return if $jci_StylesValidationFactory;
        $jci_StylesValidationFactory = True;
        $jsf_StylesValidationFactory__instance = JR.c('org::allbinary::logic::visual::dhtml::style::StylesValidationFactory').new.jinit_StylesValidationFactory_0();
    }
    method jsget_instance() is rw { $jci_StylesValidationFactory or org::allbinary::logic::visual::dhtml::style::StylesValidationFactory.jclinit; $jsf_StylesValidationFactory__instance }

    method initFields_StylesValidationFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_StylesValidationFactory or org::allbinary::logic::visual::dhtml::style::StylesValidationFactory.jclinit;
        return $jsf_StylesValidationFactory__instance;
    }
    method jinit_StylesValidationFactory_0() {
        self.jinit_Object_0();
        self.initFields_StylesValidationFactory();
        self;
    }
    multi method getInstance_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $nodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::dhtml::style::StylesData').getInstance_0().jf_NAME);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Style Present: ') ~ JR.s(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document))), self, $commonStrings.jf_GET_INSTANCE);
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Styles Present: ') ~ JR.str($nodeList.getLength_0())), self, $commonStrings.jf_GET_INSTANCE);
        }
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $stylesNode = $nodeList.item_1($index);
            my $styleNodeList = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodes_2(JR.c('org::allbinary::logic::visual::dhtml::style::StyleData').getInstance_0().jf_NAME, $stylesNode.getChildNodes_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Number Of Style Nodes Present: ') ~ JR.str($styleNodeList.size_0())), self, $commonStrings.jf_GET_INSTANCE);
            }
            {
                my $styleNodesIndex = 0;
                loop (; ($styleNodesIndex < $styleNodeList.size_0()); JR.inc('INT', $styleNodesIndex, 1)) {
                my $styleNode = $styleNodeList.get_1($styleNodesIndex);
                my $cssElementStyleNodeList = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodes_2(JR.c('org::allbinary::logic::visual::dhtml::style::css::CssElementData').getInstance_0().jf_NAME, $styleNode.getChildNodes_0());
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3((JR.s('Number Of Element Nodes Present: ') ~ JR.str($cssElementStyleNodeList.size_0())), self, $commonStrings.jf_GET_INSTANCE);
                }
                return JR.c('org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory').getInstance_1($cssElementStyleNodeList);
            }
            }
        }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3('No Style Present', self, $commonStrings.jf_GET_INSTANCE);
        }
        return JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    multi method getInstance_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        $jci_StylesValidationFactory or org::allbinary::logic::visual::dhtml::style::StylesValidationFactory.jclinit;
        my $stylesDocument = $hashMap.get_1(JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData').jsget_DOCUMENT);
        return JR.c('org::allbinary::logic::visual::dhtml::style::StylesValidationFactory').getInstance_0().getInstance_1($stylesDocument);
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::StylesValidationFactory', org::allbinary::logic::visual::dhtml::style::StylesValidationFactory);


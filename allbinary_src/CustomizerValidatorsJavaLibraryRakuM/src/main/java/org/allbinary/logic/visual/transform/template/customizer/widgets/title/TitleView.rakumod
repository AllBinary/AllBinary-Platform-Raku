# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_TitleView;
my $jsf_TitleView__NAME = 'None';

class org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_title is rw = Any;

    submethod TWEAK() { $jci_TitleView or org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleView.jclinit; }

    method jclinit() {
        return if $jci_TitleView;
        $jci_TitleView = True;
    }
    method jsget_NAME() is rw { $jci_TitleView or org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleView.jclinit; $jsf_TitleView__NAME }

    method initFields_TitleView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_TitleView_0() {
        self.jinit_Object_0();
        self.initFields_TitleView();
        $!jf_title = $jsf_TitleView__NAME;
        self;
    }
    multi method jinit_TitleView_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_TitleView();
        my $titleTextNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_TEXT, $node.getChildNodes_0());
        my $valueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE, $titleTextNode.getChildNodes_0());
        $!jf_title = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($valueNode);
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_title)) {
            $!jf_title = $jsf_TitleView__NAME;
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Title: ') ~ JR.str(self.getTitle_0())), self, 'Consructor()');
        }
        self;
    }
    multi method jinit_TitleView_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_TitleView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('HashMap: ') ~ JR.s($hashMap.toString_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self.getFormData_1($hashMap);
        self;
    }
    method getTitle_0() {
        return $!jf_title;
    }
    method getFormData_1($hashMap is copy) {
        $!jf_title = $hashMap.get_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_TEXT);
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_title)) {
            $!jf_title = $jsf_TitleView__NAME;
        }
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_TEXT, self.getTitle_0());
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = self.toHashMap_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('TitleView HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toXmlNode()');
        }
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_NAME, $hashMap);
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleView', org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleView);


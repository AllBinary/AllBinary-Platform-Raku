# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_ThemePropertiesView;

class org::allbinary::logic::visual::theme::ThemePropertiesView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_themeInterface is rw = Any;

    submethod TWEAK() { $jci_ThemePropertiesView or org::allbinary::logic::visual::theme::ThemePropertiesView.jclinit; }

    method jclinit() {
        return if $jci_ThemePropertiesView;
        $jci_ThemePropertiesView = True;
    }

    method initFields_ThemePropertiesView() {
        self;
    }
    method jinit_ThemePropertiesView_1($themeInterface is copy) {
        self.jinit_Object_0();
        self.initFields_ThemePropertiesView();
        $!jf_themeInterface = $themeInterface;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::theme::ThemeData').getInstance_0().jf_NAME, $!jf_themeInterface.toHashMap_0());
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::theme::ThemePropertiesView', org::allbinary::logic::visual::theme::ThemePropertiesView);


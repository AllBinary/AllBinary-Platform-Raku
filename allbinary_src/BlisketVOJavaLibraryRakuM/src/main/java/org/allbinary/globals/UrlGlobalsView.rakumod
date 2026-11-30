# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_UrlGlobalsView;

class org::allbinary::globals::UrlGlobalsView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {

    submethod TWEAK() { $jci_UrlGlobalsView or org::allbinary::globals::UrlGlobalsView.jclinit; }

    method jclinit() {
        return if $jci_UrlGlobalsView;
        $jci_UrlGlobalsView = True;
    }

    method initFields_UrlGlobalsView() {
        self;
    }
    method jinit_UrlGlobalsView_0() {
        self.jinit_Object_0();
        self.initFields_UrlGlobalsView();
        self;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::globals::UrlGlobalsData').jsget_WEBAPPPATH, self.jsget_URLGLOBALS.getWebappPath_0());
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::globals::UrlGlobalsData').jsget_NAME, $hashMap);
        return $node;
    }
}


JR.register('org::allbinary::globals::UrlGlobalsView', org::allbinary::globals::UrlGlobalsView);


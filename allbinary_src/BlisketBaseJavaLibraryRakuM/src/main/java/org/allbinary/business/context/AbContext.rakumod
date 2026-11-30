# Generated Code Do Not Modify
# package org.allbinary.business.context
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbContext;

class org::allbinary::business::context::AbContext is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;
    has $.jf_pageContext is rw = Any;

    submethod TWEAK() { $jci_AbContext or org::allbinary::business::context::AbContext.jclinit; }

    method jclinit() {
        return if $jci_AbContext;
        $jci_AbContext = True;
    }

    method initFields_AbContext() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_AbContext_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_Object_0();
        self.initFields_AbContext();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Properties HashMap: ') ~ JR.s($propertiesHashMap.toString_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        $!jf_propertiesHashMap = $propertiesHashMap;
        $!jf_pageContext = $pageContext;
        self;
    }
    method getWeblisketSession_0() {
        return JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($!jf_propertiesHashMap, $!jf_pageContext);
    }
    method getPageContext_0() {
        return $!jf_pageContext;
    }
    method getPropertiesHashMap_0() {
        return $!jf_propertiesHashMap;
    }
}


JR.register('org::allbinary::business::context::AbContext', org::allbinary::business::context::AbContext);


# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoHttpComposite;

class org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_transformInfoInterface is rw = Any;

    submethod TWEAK() { $jci_TransformInfoHttpComposite or org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoHttpComposite;
        $jci_TransformInfoHttpComposite = True;
    }

    method initFields_TransformInfoHttpComposite() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_TransformInfoHttpComposite_1($transformInfoInterface is copy) {
        self.jinit_Object_0();
        self.initFields_TransformInfoHttpComposite();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        $!jf_transformInfoInterface = $transformInfoInterface;
        self;
    }
    method getTransformInfoInterface_0() {
        return $!jf_transformInfoInterface;
    }
    method getWeblisketSession_0() {
        return JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2(self.getPropertiesHashMap_0(), self.getPageContext_0());
    }
    method getPageContext_0() {
        return $!jf_transformInfoInterface.getPageContext_0();
    }
    method getPropertiesHashMap_0() {
        return $!jf_transformInfoInterface.getPropertiesHashMap_0();
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite', org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite);


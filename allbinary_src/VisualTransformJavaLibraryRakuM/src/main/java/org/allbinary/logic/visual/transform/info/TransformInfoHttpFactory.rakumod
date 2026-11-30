# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoHttpFactory;

class org::allbinary::logic::visual::transform::info::TransformInfoHttpFactory is java::lang::Object {

    submethod TWEAK() { $jci_TransformInfoHttpFactory or org::allbinary::logic::visual::transform::info::TransformInfoHttpFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoHttpFactory;
        $jci_TransformInfoHttpFactory = True;
    }

    method initFields_TransformInfoHttpFactory() {
        self;
    }
    method jinit_TransformInfoHttpFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoHttpFactory();
        self;
    }
    method getInstance_2($propertiesHashMap is copy, $pageContext is copy) {
        $jci_TransformInfoHttpFactory or org::allbinary::logic::visual::transform::info::TransformInfoHttpFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            my $weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($propertiesHashMap, $pageContext);
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($weblisketSession.getStoreName_0()))) {
                my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($weblisketSession.getStoreName_0());
                if ((($storeFrontInterface).defined)) {
                    return JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttpStore').new.jinit_TransformInfoHttpStore_3($storeFrontInterface, $propertiesHashMap, $pageContext);
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No StoreFront with: ') ~ JR.s($weblisketSession.getStoreName_0()))));
                }
            } else {
                return JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttpContext').new.jinit_TransformInfoHttpContext_2($propertiesHashMap, $pageContext);
            }
            CATCH { default {
                my $jcaughtN71633 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71633, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71633;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'TransformInfoFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71633);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoHttpFactory', org::allbinary::logic::visual::transform::info::TransformInfoHttpFactory);


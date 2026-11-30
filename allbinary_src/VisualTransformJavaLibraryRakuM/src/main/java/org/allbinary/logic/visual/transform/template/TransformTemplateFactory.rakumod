# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformTemplateFactory;
my $jsf_TransformTemplateFactory__instance = Any;

class org::allbinary::logic::visual::transform::template::TransformTemplateFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformTemplateFactory or org::allbinary::logic::visual::transform::template::TransformTemplateFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformTemplateFactory;
        $jci_TransformTemplateFactory = True;
        $jsf_TransformTemplateFactory__instance = JR.c('org::allbinary::logic::visual::transform::template::TransformTemplateFactory').new.jinit_TransformTemplateFactory_0();
    }
    method jsget_instance() is rw { $jci_TransformTemplateFactory or org::allbinary::logic::visual::transform::template::TransformTemplateFactory.jclinit; $jsf_TransformTemplateFactory__instance }

    method initFields_TransformTemplateFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransformTemplateFactory or org::allbinary::logic::visual::transform::template::TransformTemplateFactory.jclinit;
        return $jsf_TransformTemplateFactory__instance;
    }
    method jinit_TransformTemplateFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformTemplateFactory();
        self;
    }
    method getInstance_4($abeClientInformation is copy, $templateName is copy, $propertiesHashMap is copy, $pageContext is copy) {
        {
            my $transformInfoEntity = JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0();
            my $transformInfoInterface = $transformInfoEntity.get_3($templateName, $propertiesHashMap, $pageContext);
            return JR.c('org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory').getInstance_0().getInstance_2($abeClientInformation, $transformInfoInterface);
            CATCH { default {
                my $jcaughtN72692 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72692, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72692;
            my $error = 'Failed To Get Instance';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4((JR.s((JR.s($error) ~ JR.s($templateName))) ~ JR.s('->TemplateFactory')), self, 'getInstance(viewName, HashMap, PageContext)', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN72692);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::visual::transform::template::TransformTemplateFactory', org::allbinary::logic::visual::transform::template::TransformTemplateFactory);


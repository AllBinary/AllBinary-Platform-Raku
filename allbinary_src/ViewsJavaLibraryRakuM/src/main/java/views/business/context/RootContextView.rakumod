# Generated Code Do Not Modify
# package views.business.context
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::logic::visual::transform::template::TransformTemplateInterface;
my $jci_RootContextView;

class views::business::context::RootContextView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::logic::visual::transform::template::TransformTemplateInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_RootContextView or views::business::context::RootContextView.jclinit; }

    method jclinit() {
        return if $jci_RootContextView;
        $jci_RootContextView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_RootContextView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_RootContextView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_RootContextView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'RootContextView()');
        }
        self;
    }
    method view_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s(self.getTransformInfoInterface_0().getName_0())), self, 'view()');
            }
            my $viewName = self.getName_0();
            my $componentInterface = JR.c('org::allbinary::logic::visual::transform::TransformFactory').getInstance_0().getInstance_3(self.jf_abeClientInformation, $viewName, self.getTransformInfoInterface_0());
            return $componentInterface.view_0();
            CATCH { default {
                my $jcaughtN70884 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70884, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70884;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70884);
                }
            } }
        }
    }
    method getName_0() {
        {
            my $objectConfig = JR.c('views::business::context::modules::storefront::customizer::template::objectConfig::NoTemplateTransformInfoObjectConfig').new.jinit_NoTemplateTransformInfoObjectConfig_2(self.getTransformInfoInterface_0(), self.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0());
            my $componentsVector = $objectConfig.getTransforms_0();
            if (($componentsVector.size_0() == 0)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Template View Not Set - No Components'));
            }
            if (($componentsVector.size_0() > 1)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('To Many Root Template Views: ') ~ JR.str($componentsVector.size_0()))));
            }
            my $transformInfoInterface = $componentsVector.get_1(0);
            my $viewName = $transformInfoInterface.getName_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Root Template With View Name: ') ~ JR.s($viewName)), self, 'getName()');
            }
            if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($viewName)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Template View Not Set - No View Name'));
            }
            return $viewName;
            CATCH { default {
                my $jcaughtN71370 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71370, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71370;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'getName()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71370);
                }
            } }
        }
    }
}


JR.register('views::business::context::RootContextView', views::business::context::RootContextView);


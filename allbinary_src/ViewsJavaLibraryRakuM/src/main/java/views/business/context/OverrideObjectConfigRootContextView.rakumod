# Generated Code Do Not Modify
# package views.business.context
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
my $jci_OverrideObjectConfigRootContextView;

class views::business::context::OverrideObjectConfigRootContextView is views::business::context::modules::storefront::HttpStoreComponentView {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_OverrideObjectConfigRootContextView or views::business::context::OverrideObjectConfigRootContextView.jclinit; }

    method jclinit() {
        return if $jci_OverrideObjectConfigRootContextView;
        $jci_OverrideObjectConfigRootContextView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_OverrideObjectConfigRootContextView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OverrideObjectConfigRootContextView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_OverrideObjectConfigRootContextView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'OverrideObjectRootContextView()');
        }
        self;
    }
    method view_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s(self.getTransformInfoInterface_0().getName_0())), self, 'view()');
            }
            my $rootTransformInfoInterface = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttp').new.jinit_TransformInfoHttp_1(self.getTransformInfoInterface_0());
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.getTransformInfoInterface_0().getStoreName_0());
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
            my $nameStart = $stringBuffer.toString_0();
            if ((self.getTransformInfoInterface_0().getName_0().indexOf_1(JR.c('org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData').jsget_NAME) > 0)) {
                $rootTransformInfoInterface.setName_1((JR.s($nameStart) ~ JR.s(JR.c('org::allbinary::logic::visual::transform::info::GeneratorTransformInfoData').jsget_NAME)));
            } elsif ((self.getTransformInfoInterface_0().getName_0().indexOf_1(JR.c('org::allbinary::logic::visual::transform::info::RootTransformInfoData').jsget_NAME) > 0)) {
                $rootTransformInfoInterface.setName_1((JR.s($nameStart) ~ JR.s(JR.c('org::allbinary::logic::visual::transform::info::RootTransformInfoData').jsget_NAME)));
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Override Currently Not Supported'));
            }
            my $overrideObjectConfigDocument = self.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Retrieved OverrideObjectConfig: ') ~ JR.s(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($overrideObjectConfigDocument))), self, 'view()');
            }
            my $transformFactory = JR.c('org::allbinary::logic::visual::transform::TransformFactory').getInstance_0();
            my $rootComponentInterface = $transformFactory.getInstance_3(self.jf_abeClientInformation, $rootTransformInfoInterface.getName_0(), $rootTransformInfoInterface);
            my $transformTemplateInterface = $rootComponentInterface;
            my $componentInterface = $transformFactory.getInstance_3(self.jf_abeClientInformation, $transformTemplateInterface.getName_0(), $rootComponentInterface.getTransformInfoInterface_0());
            my $transformInfoObjectConfigInterface = JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory').getInstance_0().getInstance_3(self.jf_abeClientInformation, $componentInterface.getTransformInfoInterface_0(), $overrideObjectConfigDocument);
            $componentInterface.getTransformInfoInterface_0().setObjectConfigInterface_1($transformInfoObjectConfigInterface);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Set OverrideObjectConfig: ') ~ JR.s($componentInterface.getTransformInfoInterface_0().getObjectConfigInterface_0().toString_0())), self, 'view()');
            }
            return $componentInterface.view_0();
            CATCH { default {
                my $jcaughtN71129 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71129, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71129;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71129);
                }
            } }
        }
    }
}


JR.register('views::business::context::OverrideObjectConfigRootContextView', views::business::context::OverrideObjectConfigRootContextView);


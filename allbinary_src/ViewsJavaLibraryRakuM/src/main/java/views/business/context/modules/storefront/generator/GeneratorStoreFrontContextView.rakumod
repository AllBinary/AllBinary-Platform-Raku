# Generated Code Do Not Modify
# package views.business.context.modules.storefront.generator
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
my $jci_GeneratorStoreFrontContextView;

class views::business::context::modules::storefront::generator::GeneratorStoreFrontContextView is views::business::context::modules::storefront::HttpStoreComponentView {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_GeneratorStoreFrontContextView or views::business::context::modules::storefront::generator::GeneratorStoreFrontContextView.jclinit; }

    method jclinit() {
        return if $jci_GeneratorStoreFrontContextView;
        $jci_GeneratorStoreFrontContextView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_GeneratorStoreFrontContextView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GeneratorStoreFrontContextView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_GeneratorStoreFrontContextView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method view_1($group is copy) {
        my $result = JR.c('org::allbinary::logic::visual::transform::generator::TransformsGeneratorUtil').getInstance_0().generateComponentsFromObjectConfig_3(self.jf_abeClientInformation, self.getTransformInfoInterface_0(), $group);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPEXTRAOUTPUT)) {
            return $result;
        } else {
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        }
    }
    method view_0() {
        {
            return self.view_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_ALL);
            CATCH { default {
                my $jcaughtN70181 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70181, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70181;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70181);
                }
            } }
        }
    }
}


JR.register('views::business::context::modules::storefront::generator::GeneratorStoreFrontContextView', views::business::context::modules::storefront::generator::GeneratorStoreFrontContextView);


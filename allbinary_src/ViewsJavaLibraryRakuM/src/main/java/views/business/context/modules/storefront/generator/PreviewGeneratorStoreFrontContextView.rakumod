# Generated Code Do Not Modify
# package views.business.context.modules.storefront.generator
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::generator::GeneratorStoreFrontContextView;
my $jci_PreviewGeneratorStoreFrontContextView;

class views::business::context::modules::storefront::generator::PreviewGeneratorStoreFrontContextView is views::business::context::modules::storefront::generator::GeneratorStoreFrontContextView {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PreviewGeneratorStoreFrontContextView or views::business::context::modules::storefront::generator::PreviewGeneratorStoreFrontContextView.jclinit; }

    method jclinit() {
        return if $jci_PreviewGeneratorStoreFrontContextView;
        $jci_PreviewGeneratorStoreFrontContextView = True;
        views::business::context::modules::storefront::generator::GeneratorStoreFrontContextView.jclinit;
    }

    method initFields_PreviewGeneratorStoreFrontContextView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PreviewGeneratorStoreFrontContextView_1($transformInfoInterface is copy) {
        self.jinit_GeneratorStoreFrontContextView_1($transformInfoInterface);
        self.initFields_PreviewGeneratorStoreFrontContextView();
        self;
    }
    method view_0() {
        {
            my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
            $httpTransformInfoInterface.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_PARTIAL, (JR.s(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE) ~ JR.s(JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_PREVIEW)));
            return self.view_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_PREVIEW);
            CATCH { default {
                my $jcaughtN69801 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69801, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69801;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69801);
                }
            } }
        }
    }
}


JR.register('views::business::context::modules::storefront::generator::PreviewGeneratorStoreFrontContextView', views::business::context::modules::storefront::generator::PreviewGeneratorStoreFrontContextView);


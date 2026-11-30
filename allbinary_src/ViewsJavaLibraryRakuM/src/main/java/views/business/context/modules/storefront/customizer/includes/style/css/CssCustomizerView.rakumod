# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.css
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
my $jci_CssCustomizerView;

class views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView is views::business::context::modules::storefront::HttpStoreComponentView {
    has $.jf_logUtil is rw = Any;
    has $.jf_styleValidationInterface is rw = Any;

    submethod TWEAK() { $jci_CssCustomizerView or views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView.jclinit; }

    method jclinit() {
        return if $jci_CssCustomizerView;
        $jci_CssCustomizerView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_CssCustomizerView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CssCustomizerView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_CssCustomizerView();
        self;
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1($!jf_styleValidationInterface);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN69799 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69799, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69799;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69799);
                }
            } }
        }
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView', views::business::context::modules::storefront::customizer::includes::style::css::CssCustomizerView);


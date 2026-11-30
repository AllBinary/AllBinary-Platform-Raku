# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.theme
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
my $jci_ThemeCustomizerView;

class views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView is views::business::context::modules::storefront::HttpStoreComponentView {
    has $.jf_logUtil is rw = Any;
    has $.jf_validationInterface is rw = Any;

    submethod TWEAK() { $jci_ThemeCustomizerView or views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView.jclinit; }

    method jclinit() {
        return if $jci_ThemeCustomizerView;
        $jci_ThemeCustomizerView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_ThemeCustomizerView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ThemeCustomizerView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_ThemeCustomizerView();
        self;
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1($!jf_validationInterface);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN69790 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69790, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69790;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69790);
                }
            } }
        }
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView', views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView);


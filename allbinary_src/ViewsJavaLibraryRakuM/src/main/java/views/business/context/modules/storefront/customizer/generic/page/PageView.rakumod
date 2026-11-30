# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.generic.page
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
my $jci_PageView;

class views::business::context::modules::storefront::customizer::generic::page::PageView is views::business::context::modules::storefront::HttpStoreComponentView {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PageView or views::business::context::modules::storefront::customizer::generic::page::PageView.jclinit; }

    method jclinit() {
        return if $jci_PageView;
        $jci_PageView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_PageView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PageView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_PageView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method view_0() {
        {
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN69645 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69645, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69645;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69645);
                }
            } }
        }
    }
}


JR.register('views::business::context::modules::storefront::customizer::generic::page::PageView', views::business::context::modules::storefront::customizer::generic::page::PageView);


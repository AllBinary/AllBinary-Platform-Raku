# Generated Code Do Not Modify
# package views.admin.storefront
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
my $jci_StoreFrontComponent;

class views::admin::storefront::StoreFrontComponent is views::business::context::modules::storefront::HttpStoreComponentView {
    has $.jf_logUtil is rw = Any;
    has $.jf_newStoreFrontInterface is rw = Any;

    submethod TWEAK() { $jci_StoreFrontComponent or views::admin::storefront::StoreFrontComponent.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontComponent;
        $jci_StoreFrontComponent = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_StoreFrontComponent() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreFrontComponent_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_StoreFrontComponent();
        $!jf_newStoreFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFront').new.jinit_StoreFront_1(self.getPageContext_0().getRequest_0());
        if ((!($!jf_newStoreFrontInterface.getName_0()).defined)) {
            $!jf_newStoreFrontInterface.setName_1(self.getWeblisketSession_0().getStoreName_0());
        }
        self;
    }
    method view_0() {
        {
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN71117 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71117, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71117;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71117);
                }
            } }
        }
    }
}


JR.register('views::admin::storefront::StoreFrontComponent', views::admin::storefront::StoreFrontComponent);


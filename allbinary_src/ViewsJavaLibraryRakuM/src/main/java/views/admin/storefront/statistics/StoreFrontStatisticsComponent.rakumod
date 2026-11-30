# Generated Code Do Not Modify
# package views.admin.storefront.statistics
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
my $jci_StoreFrontStatisticsComponent;

class views::admin::storefront::statistics::StoreFrontStatisticsComponent is views::business::context::modules::storefront::HttpStoreComponentView {
    has $.jf_logUtil is rw = Any;
    has $.jf_newStoreFrontInterface is rw = Any;
    has $.jf_domNodeInterface is rw = Any;

    submethod TWEAK() { $jci_StoreFrontStatisticsComponent or views::admin::storefront::statistics::StoreFrontStatisticsComponent.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontStatisticsComponent;
        $jci_StoreFrontStatisticsComponent = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_StoreFrontStatisticsComponent() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreFrontStatisticsComponent_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_StoreFrontStatisticsComponent();
        $!jf_newStoreFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($transformInfoInterface.getStoreName_0());
        $!jf_domNodeInterface = JR.c('org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatisticsView').new.jinit_RealTimeStoreFrontStatisticsView_2(JR.c('org::allbinary::business::context::modules::storefront::statistics::RealTimeStoreFrontStatistics').new.jinit_RealTimeStoreFrontStatistics_1($!jf_newStoreFrontInterface), self.getWeblisketSession_0().getRole_0());
        self;
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1($!jf_domNodeInterface);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN71407 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71407, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71407;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71407);
                }
            } }
        }
    }
}


JR.register('views::admin::storefront::statistics::StoreFrontStatisticsComponent', views::admin::storefront::statistics::StoreFrontStatisticsComponent);


# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.hedges.header
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_TopBarView;

class views::business::context::modules::storefront::customizer::hedges::header::TopBarView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_heading is rw = Any;

    submethod TWEAK() { $jci_TopBarView or views::business::context::modules::storefront::customizer::hedges::header::TopBarView.jclinit; }

    method jclinit() {
        return if $jci_TopBarView;
        $jci_TopBarView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_TopBarView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TopBarView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_TopBarView();
        self;
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1(self);
    }
    method toXmlNode_1($document is copy) {
        {
            return $!jf_heading.toXmlNode_1($document);
            CATCH { default {
                my $jcaughtN70540 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70540, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70540;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70540);
                }
            } }
        }
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN70811 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70811, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70811;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70811);
                }
            } }
        }
    }
}


JR.register('views::business::context::modules::storefront::customizer::hedges::header::TopBarView', views::business::context::modules::storefront::customizer::hedges::header::TopBarView);


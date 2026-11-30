# Generated Code Do Not Modify
# package views.admin.workflow
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_WorkFlowView;

class views::admin::workflow::WorkFlowView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_workFlowInterface is rw = Any;

    submethod TWEAK() { $jci_WorkFlowView or views::admin::workflow::WorkFlowView.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowView;
        $jci_WorkFlowView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_WorkFlowView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_WorkFlowView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_WorkFlowView();
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            return Any;
            CATCH { default {
                my $jcaughtN70207 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70207, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70207;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'toXmlNode()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70207);
                }
            } }
        }
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1(self);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN70497 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70497, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70497;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70497);
                }
            } }
        }
    }
}


JR.register('views::admin::workflow::WorkFlowView', views::admin::workflow::WorkFlowView);


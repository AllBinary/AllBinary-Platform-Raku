# Generated Code Do Not Modify
# package views.admin.workflow
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_WorkFlowsView;

class views::admin::workflow::WorkFlowsView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_workFlowsVector is rw = Any;

    submethod TWEAK() { $jci_WorkFlowsView or views::admin::workflow::WorkFlowsView.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowsView;
        $jci_WorkFlowsView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_WorkFlowsView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_WorkFlowsView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_WorkFlowsView();
        $!jf_workFlowsVector = JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0().get_1(self.getWeblisketSession_0().getStoreName_0());
        self;
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1(self);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN71377 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71377, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71377;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71377);
                }
            } }
        }
    }
    method toXmlNode_1($document is copy) {
        {
            my $node = $document.createElement_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_WORKFLOWS);
            my $size = $!jf_workFlowsVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $workFlowInterface = $!jf_workFlowsVector.get_1($index);
            }
            }
            return $node;
            CATCH { default {
                my $jcaughtN71624 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71624, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71624;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'toXmlNode()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71624);
                }
            } }
        }
    }
}


JR.register('views::admin::workflow::WorkFlowsView', views::admin::workflow::WorkFlowsView);


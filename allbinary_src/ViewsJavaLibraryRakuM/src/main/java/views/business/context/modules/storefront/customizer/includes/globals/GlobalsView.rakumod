# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.globals
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_GlobalsView;

class views::business::context::modules::storefront::customizer::includes::globals::GlobalsView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_globalsValidation is rw = Any;

    submethod TWEAK() { $jci_GlobalsView or views::business::context::modules::storefront::customizer::includes::globals::GlobalsView.jclinit; }

    method jclinit() {
        return if $jci_GlobalsView;
        $jci_GlobalsView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_GlobalsView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GlobalsView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_GlobalsView();
        $!jf_globalsValidation = JR.c('org::allbinary::logic::visual::transform::template::customizer::includes::globals::GlobalsValidation').new.jinit_GlobalsValidation_1(self.getWeblisketSession_0().getStoreName_0());
        self;
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1($!jf_globalsValidation);
    }
    method toXmlNode_1($document is copy) {
        {
            return $!jf_globalsValidation.toXmlNode_1($document);
            CATCH { default {
                my $jcaughtN70777 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70777, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70777;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70777);
                }
            } }
        }
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN71048 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71048, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71048;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71048);
                }
            } }
        }
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::globals::GlobalsView', views::business::context::modules::storefront::customizer::includes::globals::GlobalsView);


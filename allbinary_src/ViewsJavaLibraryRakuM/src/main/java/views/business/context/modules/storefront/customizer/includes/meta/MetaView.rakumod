# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.meta
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_MetaView;

class views::business::context::modules::storefront::customizer::includes::meta::MetaView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_metasValidation is rw = Any;

    submethod TWEAK() { $jci_MetaView or views::business::context::modules::storefront::customizer::includes::meta::MetaView.jclinit; }

    method jclinit() {
        return if $jci_MetaView;
        $jci_MetaView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_MetaView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_MetaView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_MetaView();
        $!jf_metasValidation = JR.c('org::allbinary::logic::visual::transform::template::customizer::includes::meta::MetasValidation').new.jinit_MetasValidation_1(self.getWeblisketSession_0().getStoreName_0());
        self;
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1($!jf_metasValidation);
    }
    method toXmlNode_1($document is copy) {
        {
            return $!jf_metasValidation.toXmlNode_1($document);
            CATCH { default {
                my $jcaughtN70782 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70782, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70782;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70782);
                }
            } }
        }
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN71053 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71053, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71053;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71053);
                }
            } }
        }
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::meta::MetaView', views::business::context::modules::storefront::customizer::includes::meta::MetaView);


# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_GenericBodyCustomizerView;
my $jsf_GenericBodyCustomizerView__NAME = 'None';

class views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_body is rw = Any;

    submethod TWEAK() { $jci_GenericBodyCustomizerView or views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView.jclinit; }

    method jclinit() {
        return if $jci_GenericBodyCustomizerView;
        $jci_GenericBodyCustomizerView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }
    method jsget_NAME() is rw { $jci_GenericBodyCustomizerView or views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView.jclinit; $jsf_GenericBodyCustomizerView__NAME }

    method initFields_GenericBodyCustomizerView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GenericBodyCustomizerView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_GenericBodyCustomizerView();
        self;
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1($!jf_body);
        self.addDomNodeInterface_1(self);
    }
    method toXmlNode_1($document is copy) {
        my $pageName = JR.c('org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil').getInstance_0().getPageNameHack_2(self.getTransformInfoInterface_0().getName_0(), self.getWeblisketSession_0().getStoreName_0());
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($pageName)) {
            $pageName = $jsf_GenericBodyCustomizerView__NAME;
        }
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::page::PageData').getInstance_0().jf_NAME, $pageName);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            my $success = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(self.getDoc_0());
            my $result = JR.c('org::allbinary::logic::visual::transform::StoreTransformer').new.jinit_StoreTransformer_2(self.jf_abeClientInformation, self.getTransformInfoInterface_0()).translate_1($success);
            return JR.c('org::apache::commons::lang3::StringEscapeUtils').unescapeHtml3_1($result);
            CATCH { default {
                my $jcaughtN72048 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72048, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72048;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN72048);
                }
            } }
        }
    }
}


JR.register('views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView', views::business::context::modules::storefront::customizer::bodies::generic::GenericBodyCustomizerView);


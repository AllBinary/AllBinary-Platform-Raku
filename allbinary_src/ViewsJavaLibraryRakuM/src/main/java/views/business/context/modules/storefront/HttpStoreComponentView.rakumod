# Generated Code Do Not Modify
# package views.business.context.modules.storefront
use v6.d;
need JR;
need java::lang::Object;
need views::HttpComponentView;
my $jci_HttpStoreComponentView;

class views::business::context::modules::storefront::HttpStoreComponentView is views::HttpComponentView {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_HttpStoreComponentView or views::business::context::modules::storefront::HttpStoreComponentView.jclinit; }

    method jclinit() {
        return if $jci_HttpStoreComponentView;
        $jci_HttpStoreComponentView = True;
        views::HttpComponentView.jclinit;
    }

    method initFields_HttpStoreComponentView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_HttpStoreComponentView_1($transformInfoInterface is copy) {
        self.jinit_HttpComponentView_1($transformInfoInterface);
        self.initFields_HttpStoreComponentView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self.setTransformDocumentInterface_1(JR.c('org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory').getInstance_2(self.getPageContext_0(), self.getWeblisketSession_0()));
        self;
    }
    method view_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'view');
            }
            self.toXmlDoc_0();
            my $success = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(self.getDoc_0());
            my $result = JR.c('org::allbinary::logic::visual::transform::StoreTransformer').new.jinit_StoreTransformer_2(self.jf_abeClientInformation, self.getTransformInfoInterface_0()).translate_1($success);
            return $result;
            CATCH { default {
                my $jcaughtN70472 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70472, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70472;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'view', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70472);
                }
            } }
        }
    }
}


JR.register('views::business::context::modules::storefront::HttpStoreComponentView', views::business::context::modules::storefront::HttpStoreComponentView);


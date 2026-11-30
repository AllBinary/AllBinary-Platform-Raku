# Generated Code Do Not Modify
# package views.business.context
use v6.d;
need JR;
need java::lang::Object;
need views::HttpComponentView;
my $jci_HttpContextView;

class views::business::context::HttpContextView is views::HttpComponentView {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_HttpContextView or views::business::context::HttpContextView.jclinit; }

    method jclinit() {
        return if $jci_HttpContextView;
        $jci_HttpContextView = True;
        views::HttpComponentView.jclinit;
    }

    method initFields_HttpContextView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_HttpContextView_1($transformInfoInterface is copy) {
        self.jinit_HttpComponentView_1($transformInfoInterface);
        self.initFields_HttpContextView();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($transformInfoInterface.getName_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self.setTransformDocumentInterface_1(JR.c('org::allbinary::logic::visual::transform::data::TransformHttpRequestDocumentFactory').getInstance_2(self.getPageContext_0(), self.getWeblisketSession_0()));
        self;
    }
    method view_0() {
        {
            self.toXmlDoc_0();
            my $success = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(self.getDoc_0());
            my $result = JR.c('org::allbinary::logic::visual::transform::ContextTransformer').new.jinit_ContextTransformer_2(self.jf_abeClientInformation, self.getTransformInfoInterface_0()).translate_1($success);
            return $result;
            CATCH { default {
                my $jcaughtN70456 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70456, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70456;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'view', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70456);
                }
            } }
        }
    }
}


JR.register('views::business::context::HttpContextView', views::business::context::HttpContextView);


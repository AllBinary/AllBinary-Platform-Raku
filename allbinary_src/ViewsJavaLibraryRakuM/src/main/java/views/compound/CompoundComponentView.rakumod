# Generated Code Do Not Modify
# package views.compound
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
my $jci_CompoundComponentView;

class views::compound::CompoundComponentView is views::business::context::modules::storefront::HttpStoreComponentView {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CompoundComponentView or views::compound::CompoundComponentView.jclinit; }

    method jclinit() {
        return if $jci_CompoundComponentView;
        $jci_CompoundComponentView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_CompoundComponentView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CompoundComponentView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_CompoundComponentView();
        self;
    }
    method view_0() {
        {
            my $success = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(self.getDoc_0());
            my $result = JR.c('views::compound::CompoundTransform').new.jinit_CompoundTransform_1(self.getTransformInfoInterface_0()).translate_1($success);
            return $result;
            CATCH { default {
                my $jcaughtN70035 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70035, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70035;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70035);
                }
            } }
        }
    }
}


JR.register('views::compound::CompoundComponentView', views::compound::CompoundComponentView);


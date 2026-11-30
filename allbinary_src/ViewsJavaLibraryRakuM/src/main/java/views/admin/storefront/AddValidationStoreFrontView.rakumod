# Generated Code Do Not Modify
# package views.admin.storefront
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::HttpContextView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_AddValidationStoreFrontView;

class views::admin::storefront::AddValidationStoreFrontView is views::business::context::HttpContextView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_newStoreFrontInterface is rw = Any;

    submethod TWEAK() { $jci_AddValidationStoreFrontView or views::admin::storefront::AddValidationStoreFrontView.jclinit; }

    method jclinit() {
        return if $jci_AddValidationStoreFrontView;
        $jci_AddValidationStoreFrontView = True;
        views::business::context::HttpContextView.jclinit;
    }

    method initFields_AddValidationStoreFrontView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AddValidationStoreFrontView_1($transformInfoInterface is copy) {
        self.jinit_HttpContextView_1($transformInfoInterface);
        self.initFields_AddValidationStoreFrontView();
        $!jf_newStoreFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFront').new.jinit_StoreFront_1(self.getPageContext_0().getRequest_0());
        if ((!($!jf_newStoreFrontInterface.getName_0()).defined)) {
            $!jf_newStoreFrontInterface.setName_1(self.getWeblisketSession_0().getStoreName_0());
        }
        self;
    }
    method isValid_0() {
        {
            my $valid = True;
            if ((JR.same($!jf_newStoreFrontInterface.isValid_0(), False))) {
                $valid = False;
            }
            if (((JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($!jf_newStoreFrontInterface.getName_0())).defined)) {
                $valid = False;
            }
            if (JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(self.getStoreViewsPath_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING)).isFile_0()) {
                $valid = False;
            }
            return $valid;
            CATCH { default {
                my $jcaughtN73173 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73173, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73173;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73173);
                }
            } }
        }
    }
    method getStoreViewsPath_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
        $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
        $stringBuffer.append_1($!jf_newStoreFrontInterface.getName_0());
        return $stringBuffer.toString_0();
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((JR.same($!jf_newStoreFrontInterface.isValid_0(), False))) {
                $stringBuffer.append_1($!jf_newStoreFrontInterface.validationInfo_0());
            }
            if (((JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($!jf_newStoreFrontInterface.getName_0())).defined)) {
                $stringBuffer.append_1('Store name already used<br/>');
            }
            if (JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(self.getStoreViewsPath_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING)).isFile_0()) {
                $stringBuffer.append_1('Store name clashes with template name<br/>');
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN73965 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73965, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73965;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN73965);
                }
            } }
        }
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method view_0() {
        return JR.c('views::ValidationOnlyTempUtil').getInstance_0().view_1(self);
    }
    method getTransformInfoInterface_0() {
        return self.views::business::context::HttpContextView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::storefront::AddValidationStoreFrontView', views::admin::storefront::AddValidationStoreFrontView);


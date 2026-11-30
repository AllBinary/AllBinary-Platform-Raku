# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.hedges.header
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::hedges::header::TopBarView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_InsertHeaderValidationView;

class views::business::context::modules::storefront::customizer::hedges::header::InsertHeaderValidationView is views::business::context::modules::storefront::customizer::hedges::header::TopBarView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_LOGOPATH is rw = Any;

    submethod TWEAK() { $jci_InsertHeaderValidationView or views::business::context::modules::storefront::customizer::hedges::header::InsertHeaderValidationView.jclinit; }

    method jclinit() {
        return if $jci_InsertHeaderValidationView;
        $jci_InsertHeaderValidationView = True;
        views::business::context::modules::storefront::customizer::hedges::header::TopBarView.jclinit;
    }

    method initFields_InsertHeaderValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_LOGOPATH = 'logo/';
        self;
    }
    method jinit_InsertHeaderValidationView_1($transformInfoInterface is copy) {
        self.jinit_TopBarView_1($transformInfoInterface);
        self.initFields_InsertHeaderValidationView();
        my $multipartRequestHashMap = JR.c('org::allbinary::logic::communication::http::request::MultipartRequestParams').new.jinit_MultipartRequestParams_1(self.getPageContext_0()).toHashMap_0();
        my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getWeblisketSession_0().getStoreName_0());
        my $fullPath = (JR.s((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s($storeFrontInterface.getCurrentHostNamePath_0()))) ~ JR.s($!jf_LOGOPATH));
        $multipartRequestHashMap.put_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_IMAGEPATH, $fullPath);
        self.jf_heading = JR.c('org::allbinary::logic::visual::transform::template::customizer::hedges::heading::HeadingValidation').new.jinit_HeadingValidation_1($multipartRequestHashMap);
        self;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method isValid_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('topbarValidation', self, self.jf_commonStrings.jf_IS_VALID);
            }
            my $isValid = self.jf_heading.isValid_0();
            if ((JR.same($isValid, True))) {
                JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0().insert_2(self.getTransformInfoInterface_0(), self);
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN72714 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72714, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72714;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN72714);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.jf_heading.validationInfo_0());
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN73201 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73201, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73201;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN73201);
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
    method getTransformInfoInterface_0() {
        return self.views::business::context::modules::storefront::customizer::hedges::header::TopBarView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::hedges::header::InsertHeaderValidationView', views::business::context::modules::storefront::customizer::hedges::header::InsertHeaderValidationView);


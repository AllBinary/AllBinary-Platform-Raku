# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.theme
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditThemeValidationView;

class views::business::context::modules::storefront::customizer::includes::style::theme::EditThemeValidationView is views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_EditThemeValidationView or views::business::context::modules::storefront::customizer::includes::style::theme::EditThemeValidationView.jclinit; }

    method jclinit() {
        return if $jci_EditThemeValidationView;
        $jci_EditThemeValidationView = True;
        views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView.jclinit;
    }

    method initFields_EditThemeValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_EditThemeValidationView_1($transformInfoInterface is copy) {
        self.jinit_ThemeCustomizerView_1($transformInfoInterface);
        self.initFields_EditThemeValidationView();
        self;
    }
    method isValid_0() {
        {
            my $isValid = True;
            my $categoryFactoryInterface = JR.c('org::allbinary::business::category::store::theme::StoreThemeCategoryFactory').new.jinit_StoreThemeCategoryFactory_1(self.getTransformInfoInterface_0());
            my $categoryLoaderInterface = JR.c('org::allbinary::data::tree::category::CategoryLoaderFactory').getInstance_1($categoryFactoryInterface);
            my $rootStoreThemeCategoryInterface = $categoryFactoryInterface.getRootInstance_0();
            my $storeThemeCategoryInterface = $categoryLoaderInterface.getAll_1($rootStoreThemeCategoryInterface);
            self.jf_validationInterface = JR.c('org::allbinary::business::category::store::theme::StoreThemeCategoryPathValidationView').new.jinit_StoreThemeCategoryPathValidationView_1($storeThemeCategoryInterface);
            $isValid = self.jf_validationInterface.isValid_0();
            my $domNodeInterface = self.jf_validationInterface;
            my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
            $document.appendChild_1($domNodeInterface.toXmlNode_1($document));
            my $documentString = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($document);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.putF_3((JR.s('Setting Data: ') ~ JR.s($documentString)), self, self.jf_commonStrings.jf_CONSTRUCTOR);
            }
            self.getTransformInfoInterface_0().setData_1($documentString);
            return $isValid;
            CATCH { default {
                my $jcaughtN71123 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71123, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71123;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71123);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.jf_validationInterface.validationInfo_0());
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN72089 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72089, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72089;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN72089);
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
        return self.views::business::context::modules::storefront::customizer::includes::style::theme::ThemeCustomizerView::getTransformInfoInterface_0();
    }
}


JR.register('views::business::context::modules::storefront::customizer::includes::style::theme::EditThemeValidationView', views::business::context::modules::storefront::customizer::includes::style::theme::EditThemeValidationView);


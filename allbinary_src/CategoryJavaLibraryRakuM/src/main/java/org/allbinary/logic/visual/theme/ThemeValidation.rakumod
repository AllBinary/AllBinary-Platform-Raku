# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::theme::ThemeInterface;
need org::allbinary::logic::control::validate::ValidationInterface;
need org::allbinary::data::tree::dom::DomNodeInterface;
need org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface;
my $jci_ThemeValidation;

class org::allbinary::logic::visual::theme::ThemeValidation is java::lang::Object does org::allbinary::logic::visual::theme::ThemeInterface does org::allbinary::logic::control::validate::ValidationInterface does org::allbinary::data::tree::dom::DomNodeInterface does org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_transformInfoInterface is rw = Any;
    has $.jf_styleValidationInterface is rw = Any;
    has $.jf_themeName is rw = Any;
    has $.jf_themePreviewImageName is rw = Any;
    has $.jf_webAppAbPath is rw = Any;
    has $.jf_categoryAbPath is rw = Any;
    has $.jf_fileAbPath is rw = Any;

    submethod TWEAK() { $jci_ThemeValidation or org::allbinary::logic::visual::theme::ThemeValidation.jclinit; }

    method jclinit() {
        return if $jci_ThemeValidation;
        $jci_ThemeValidation = True;
    }

    method initFields_ThemeValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ThemeValidation_3($transformInfoInterface is copy, $cssStyleValidation is copy, $categoryThemePath is copy) {
        self.jinit_Object_0();
        self.initFields_ThemeValidation();
        $!jf_transformInfoInterface = $transformInfoInterface;
        my $pathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
        my $pathUtil = JR.c('org::allbinary::logic::io::path::PathUtil').getInstance_0();
        $!jf_categoryAbPath = $pathUtil.removeNameFromPath_1($categoryThemePath);
        $!jf_themeName = $pathData.getNameFromPath_1($categoryThemePath);
        $!jf_styleValidationInterface = $cssStyleValidation;
        self.init_0();
        self;
    }
    multi method jinit_ThemeValidation_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_ThemeValidation();
        $!jf_transformInfoInterface = $transformInfoInterface;
        my $categoryThemeAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($hashMap.get_1(JR.c('org::allbinary::logic::visual::theme::ThemeData').getInstance_0().jf_PATH), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        my $pathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
        my $pathUtil = JR.c('org::allbinary::logic::io::path::PathUtil').getInstance_0();
        $!jf_categoryAbPath = $pathUtil.removeNameFromPath_1($categoryThemeAbPath.toString_0());
        $!jf_themeName = $pathData.getNameFromPath_1($categoryThemeAbPath.toString_0());
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('CategoryThemePath: ');
            $stringBuffer.append_1($categoryThemeAbPath.toString_0());
            $stringBuffer.append_1(' & CategoryPath: ');
            $stringBuffer.append_1($!jf_categoryAbPath.toString_0());
            $stringBuffer.append_1(' & ThemeName: ');
            $stringBuffer.append_1($!jf_themeName);
            $!jf_logUtil.putF_3('Http Request Constructor', self, $stringBuffer.toString_0());
        }
        self.init_0();
        self;
    }
    multi method jinit_ThemeValidation_2($storeThemeCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::store::theme::StoreThemeCategoryInterface')) }, $node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_ThemeValidation();
        $!jf_transformInfoInterface = $storeThemeCategoryInterface.getTransformInfoInterface_0();
        $!jf_categoryAbPath = $storeThemeCategoryInterface.getPath_0();
        my $themeNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::theme::ThemeData').getInstance_0().jf_NAME, $node.getChildNodes_0());
        my $valueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE, $themeNameNode.getChildNodes_0());
        $!jf_themeName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($valueNode);
        my $previewImageNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::theme::ThemeData').getInstance_0().jf_PREVIEW_IMAGE_NAME, $node.getChildNodes_0());
        my $previewImageNameValueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::data::tree::dom::DomData').jsget_VALUE, $previewImageNameNode.getChildNodes_0());
        $!jf_themePreviewImageName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($previewImageNameValueNode);
        $!jf_webAppAbPath = $storeThemeCategoryInterface.getWebAppPath_0();
        self.init_1($storeThemeCategoryInterface);
        self;
    }
    method init_0() {
        my $categoryFactoryInterface = JR.c('org::allbinary::business::category::store::theme::StoreThemeCategoryFactory').new.jinit_StoreThemeCategoryFactory_1(self.getTransformInfoInterface_0());
        my $categoryLoaderInterface = JR.c('org::allbinary::data::tree::category::CategoryLoaderFactory').getInstance_1($categoryFactoryInterface);
        my $rootStoreThemeCategoryInterface = $categoryFactoryInterface.getRootInstance_0();
        self.init_1($rootStoreThemeCategoryInterface);
    }
    method init_1($storeThemeCategoryInterface is copy) {
        $!jf_fileAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s($storeThemeCategoryInterface.getRootFilePath_0().toString_0()) ~ JR.s($!jf_categoryAbPath.toString_0())), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_webAppAbPath = $storeThemeCategoryInterface.getWebAppPath_0();
    }
    method getTransformInfoInterface_0() {
        return $!jf_transformInfoInterface;
    }
    method getName_0() {
        return $!jf_themeName;
    }
    method getPreviewImageName_0() {
        return $!jf_themePreviewImageName;
    }
    method getPreviewImagePath_0() {
        return (JR.s($!jf_webAppAbPath.toString_0()) ~ JR.s($!jf_categoryAbPath.toString_0()));
    }
    method getPath_0() {
        return $!jf_categoryAbPath.toString_0();
    }
    method getCssStyleValidation_0() {
        if ((!($!jf_styleValidationInterface).defined)) {
            my $cssStyleFileAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($!jf_fileAbPath.toString_0(), (JR.s((JR.s($!jf_themeName) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP))) ~ JR.s(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_UNCRYPTED_EXTENSION)));
            my $cryptFileReader = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_ENCRYPTED_EXTENSION);
            my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($cryptFileReader.get_1($cssStyleFileAbPath));
            $!jf_styleValidationInterface = JR.c('org::allbinary::logic::visual::transform::template::customizer::includes::style::css::template::retail::CssStyleValidation').new.jinit_CssStyleValidation_1($document);
        }
        return $!jf_styleValidationInterface;
    }
    method isValid_0() {
        {
            my $isValid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_IS_VALID);
            }
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($!jf_categoryAbPath.toString_0(), JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MINSTRING, JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $isValid = False;
            }
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($!jf_themeName, JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MINSTRING, JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $isValid = False;
            }
            if ((!self.getCssStyleValidation_0().isValid_0().booleanValue_0())) {
                $isValid = False;
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('End: ') ~ JR.str($isValid)), self, $!jf_commonStrings.jf_IS_VALID);
            }
            return $isValid;
            CATCH { default {
                my $jcaughtN76443 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76443, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76443;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, $!jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN76443);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Theme Validation Error');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN77290 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77290, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77290;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN77290);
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
    method getKey_0() {
        return self.getName_0();
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.add_1(self.getName_0());
        $vector.add_1(self.getPath_0());
        $vector.add_1(self.getPreviewImageName_0());
        $vector.add_1(self.getPreviewImagePath_0());
        return $vector;
    }
    method toHashMap_0() {
        my $themeData = JR.c('org::allbinary::logic::visual::theme::ThemeData').getInstance_0();
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2($themeData.jf_NAME, self.getName_0());
        $hashMap.put_2($themeData.jf_PATH, self.getPath_0());
        $hashMap.put_2($themeData.jf_PREVIEW_IMAGE_NAME, self.getPreviewImageName_0());
        $hashMap.put_2($themeData.jf_PREVIEW_IMAGE_PATH, self.getPreviewImagePath_0());
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::theme::ThemeData').getInstance_0().jf_NAME, self.toHashMap_0());
        my $domNodeInterface = self.getCssStyleValidation_0();
        $node.appendChild_1($domNodeInterface.toXmlNode_1($document));
        return $node;
    }
}


JR.register('org::allbinary::logic::visual::theme::ThemeValidation', org::allbinary::logic::visual::theme::ThemeValidation);


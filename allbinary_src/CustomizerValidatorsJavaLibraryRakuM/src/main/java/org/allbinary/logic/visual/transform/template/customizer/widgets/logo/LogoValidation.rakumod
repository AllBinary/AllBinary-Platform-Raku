# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_LogoValidation;

class org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoValidation is org::allbinary::logic::control::validate::Validation does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_logoFileItem is rw = Any;
    has $.jf_logoAbPath is rw = Any;
    has $.jf_logoFile is rw = Any;
    has $.jf_isFile is rw = False;

    submethod TWEAK() { $jci_LogoValidation or org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoValidation.jclinit; }

    method jclinit() {
        return if $jci_LogoValidation;
        $jci_LogoValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_LogoValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_LogoValidation_0() {
        self.jinit_Validation_0();
        self.initFields_LogoValidation();
        $!jf_isFile = False;
        $!jf_logoAbPath = Any;
        $!jf_logoFile = Any;
        self;
    }
    multi method jinit_LogoValidation_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Validation_0();
        self.initFields_LogoValidation();
        $!jf_isFile = False;
        $!jf_logoAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_IMAGEPATH, $node.getChildNodes_0()).getNodeValue_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_logoFile = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_IMAGEFILENAME, $node.getChildNodes_0()).getNodeValue_0();
        self;
    }
    multi method jinit_LogoValidation_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Validation_0();
        self.initFields_LogoValidation();
        $!jf_isFile = True;
        self.getFormData_1($hashMap);
        self;
    }
    method getFormData_1($hashMap is copy) {
        $!jf_logoFileItem = $hashMap.get_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_IMAGE);
        $!jf_logoAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($hashMap.get_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_IMAGEPATH), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        if ((($!jf_logoFileItem).defined)) {
            $!jf_logoFile = JR.c('org::allbinary::logic::communication::http::request::HttpRequestUtil').getInstance_0().generateFileName_1($!jf_logoFileItem.getName_0());
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('HashMap: ');
            $stringBuffer.append_1($hashMap.toString_0());
            $stringBuffer.append_1("\nLogoFileName: ");
            $stringBuffer.append_1($!jf_logoFile);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'getFormData()');
        }
    }
    method isValid_0() {
        {
            my $valid = True;
            my $fileData = JR.c('org::allbinary::logic::io::file::FileData').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('LogoValidation', self, self.jf_commonStrings.jf_IS_VALID);
            }
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($!jf_logoAbPath.toString_0(), 0, 512))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3((JR.s('logoPath is invalid: ') ~ JR.s($!jf_logoAbPath.toString_0())), self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($!jf_logoFile, $fileData.jf_MINLEN, $fileData.jf_MAXLEN))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3((JR.s('logoFile is invalid: ') ~ JR.s($!jf_logoFile)), self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            if ($!jf_isFile) {
                if ((!($!jf_logoFileItem).defined)) {
                    return False;
                }
                if ((($!jf_logoFileItem.getSize_0() > $fileData.jf_MAXIMAGEFILESIZE) || ($!jf_logoFileItem.getSize_0() < $fileData.jf_MINIMAGEFILESIZE))) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Image File Is Not The Right Size. ') ~ JR.str($fileData.jf_MINIMAGEFILESIZE))) ~ JR.s('< > '))) ~ JR.str($fileData.jf_MAXIMAGEFILESIZE)), self, self.jf_commonStrings.jf_IS_VALID);
                    }
                    return False;
                }
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Logo Validation: ') ~ JR.str($valid)), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return $valid;
            CATCH { default {
                my $jcaughtN72456 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72456, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72456;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN72456);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Logo is not valid.');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN73830 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73830, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73830;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN73830);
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
    method toHashMap_0() {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_IMAGE, $stringUtil.jf_EMPTY_STRING);
        if ((($!jf_logoFile).defined)) {
            $hashMap.put_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_IMAGEPATH, $!jf_logoAbPath.toString_0());
            $hashMap.put_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_IMAGEFILENAME, $!jf_logoFile);
        } else {
            $hashMap.put_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_IMAGEPATH, Any);
            $hashMap.put_2(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_IMAGEFILENAME, $!jf_logoFile);
        }
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = self.toHashMap_0();
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoData').getInstance_0().jf_NAME, $hashMap);
    }
    method processLogoFile_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Processing logoFile: ');
            $stringBuffer.append_1($!jf_logoAbPath.toString_0());
            $stringBuffer.append_1($!jf_logoFile);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'processLogoFile()');
        }
        JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoImageFileUtil').new.jinit_LogoImageFileUtil_2($!jf_logoAbPath, $!jf_logoFile).saveFiles_1($!jf_logoFileItem);
    }
}


JR.register('org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoValidation', org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoValidation);


# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.tax.modules
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::money::tax::modules::TaxModuleInterface;
my $jci_SimpleStateTaxModule;

class org::allbinary::business::user::commerce::money::tax::modules::SimpleStateTaxModule is java::lang::Object does org::allbinary::business::user::commerce::money::tax::modules::TaxModuleInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_streetAddress is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_ALL is rw = Any;
    has $.jf_STATETAXPATH is rw = Any;
    has $.jf_STATETAXFILE is rw = Any;
    has $.jf_document is rw = Any;

    submethod TWEAK() { $jci_SimpleStateTaxModule or org::allbinary::business::user::commerce::money::tax::modules::SimpleStateTaxModule.jclinit; }

    method jclinit() {
        return if $jci_SimpleStateTaxModule;
        $jci_SimpleStateTaxModule = True;
    }

    method initFields_SimpleStateTaxModule() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_ALL = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_STAR;
        $!jf_STATETAXPATH = '/generic/taxes/';
        $!jf_STATETAXFILE = 'stateTaxation.xml';
        self;
    }
    method jinit_SimpleStateTaxModule_0() {
        self.jinit_Object_0();
        self.initFields_SimpleStateTaxModule();
        self;
    }
    method getTaxRate_2($streetAddress is copy, $storeFrontInterface is copy) {
        $!jf_streetAddress = $streetAddress;
        $!jf_storeFrontInterface = $storeFrontInterface;
        my $fileAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s((JR.s((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH))) ~ JR.s($!jf_storeFrontInterface.getName_0()))) ~ JR.s($!jf_STATETAXPATH)), $!jf_STATETAXFILE);
        my $data = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_ENCRYPTED_EXTENSION).get_1($fileAbPath);
        $!jf_document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($data);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAX)) {
            $!jf_logUtil.putF_3((JR.s('Tax Doc: ') ~ JR.s(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($!jf_document))), self, 'getTaxRate');
        }
        my $state = $!jf_streetAddress.getState_0();
        my $country = $!jf_streetAddress.getCountry_0();
        $state = $state.toUpperCase_0();
        my $nodeList = $!jf_document.getElementsByTagName_1(JR.c('org::allbinary::business::user::commerce::money::tax::components::TaxData').jsget_NAME);
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $node = $nodeList.item_1($index);
            my $taxNodeChildren = $node.getChildNodes_0();
            my $streetAddressNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_NAME, $taxNodeChildren);
            my $taxableStreetAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_1($streetAddressNode);
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            if ((((!$stringValidationUtil.isEmpty_1($country)) && (!$stringValidationUtil.isEmpty_1($taxableStreetAddress.getCountry_0()))) && ($country.compareTo_1($taxableStreetAddress.getCountry_0()) == 0))) {
                if ((((($state).defined) && (($taxableStreetAddress.getState_0()).defined)) && ($state.compareTo_1($taxableStreetAddress.getState_0()) == 0))) {
                    my $rateNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::commerce::money::tax::components::TaxData').jsget_RATE, $taxNodeChildren);
                    my $taxRate = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($rateNode);
                    my $taxRateFloat = JR.f32((JR.d(JR.f32($taxRate).floatValue_0()) * 0.01e0));
                    return $taxRateFloat;
                }
            }
        }
        }
        return JR.f32(0);
    }
    method isValid_2($streetAddress is copy, $storeFrontInterface is copy) {
        {
            $!jf_streetAddress = $streetAddress;
            $!jf_storeFrontInterface = $storeFrontInterface;
            my $fileAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s((JR.s((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH))) ~ JR.s($!jf_storeFrontInterface.getName_0()))) ~ JR.s($!jf_STATETAXPATH)), $!jf_STATETAXFILE);
            my $data = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_ENCRYPTED_EXTENSION).get_1($fileAbPath);
            $!jf_document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($data);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAX)) {
                $!jf_logUtil.putF_3((JR.s('Tax Doc: ') ~ JR.s(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($!jf_document))), self, $!jf_commonStrings.jf_IS_VALID);
            }
            my $country = $!jf_streetAddress.getCountry_0();
            my $rootNode = $!jf_document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_NAME).item_1(0);
            my $nodeList = $!jf_document.getElementsByTagName_1(JR.c('org::allbinary::business::user::commerce::money::tax::components::TaxData').jsget_NAME);
            {
                my $index = 0;
                loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                my $node = $nodeList.item_1($index);
                my $taxNodeChildren = $node.getChildNodes_0();
                my $streetAddressNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_NAME, $taxNodeChildren);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAX)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('StreetAddress Node: ');
                    $stringBuffer.append_1($streetAddressNode.getNodeName_0());
                    $stringBuffer.append_1(' Value: ');
                    $stringBuffer.append_1($streetAddressNode.getNodeValue_0());
                    $stringBuffer.append_1(' Number Of Children: ');
                    $stringBuffer.appendint_1(JR.d2i($streetAddressNode.getChildNodes_0().getLength_0()));
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_IS_VALID);
                }
                my $taxableStreetAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_1($streetAddressNode);
                my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
                if ((((!$stringValidationUtil.isEmpty_1($country)) && (!$stringValidationUtil.isEmpty_1($taxableStreetAddress.getCountry_0()))) && ($taxableStreetAddress.getCountry_0().compareTo_1($!jf_ALL) == 0))) {
                    return True;
                }
                if ((((!$stringValidationUtil.isEmpty_1($country)) && (!$stringValidationUtil.isEmpty_1($taxableStreetAddress.getCountry_0()))) && ($country.compareTo_1($taxableStreetAddress.getCountry_0()) == 0))) {
                    my $state = $!jf_streetAddress.getState_0();
                    if ((($state).defined)) {
                        return True;
                    }
                }
            }
            }
            return False;
            CATCH { default {
                my $jcaughtN73815 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73815, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73815;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, $!jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN73815);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::user::commerce::money::tax::modules::SimpleStateTaxModule', org::allbinary::business::user::commerce::money::tax::modules::SimpleStateTaxModule);


# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.tax
use v6.d;
need JR;
need java::lang::Object;
my $jci_TaxFactory;
my $jsf_TaxFactory__instance = Any;

class org::allbinary::business::user::commerce::money::tax::TaxFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_TAXATIONFILENAME is rw = Any;

    submethod TWEAK() { $jci_TaxFactory or org::allbinary::business::user::commerce::money::tax::TaxFactory.jclinit; }

    method jclinit() {
        return if $jci_TaxFactory;
        $jci_TaxFactory = True;
        $jsf_TaxFactory__instance = JR.c('org::allbinary::business::user::commerce::money::tax::TaxFactory').new.jinit_TaxFactory_0();
    }
    method jsget_instance() is rw { $jci_TaxFactory or org::allbinary::business::user::commerce::money::tax::TaxFactory.jclinit; $jsf_TaxFactory__instance }

    method initFields_TaxFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_TAXATIONFILENAME = 'taxationMethod.xml';
        self;
    }
    method getInstance_0() {
        $jci_TaxFactory or org::allbinary::business::user::commerce::money::tax::TaxFactory.jclinit;
        return $jsf_TaxFactory__instance;
    }
    method jinit_TaxFactory_0() {
        self.jinit_Object_0();
        self.initFields_TaxFactory();
        self;
    }
    method getInstance_2($abeClientInformation is copy, $storeFrontInterface is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
        $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
        $stringBuffer.append_1($storeFrontInterface.getName_0());
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $stringBuffer.append_1('generic');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $stringBuffer.append_1('taxes');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        my $abPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), $!jf_TAXATIONFILENAME);
        my $transformInfoObjectConfigData = JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0();
        my $data = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2($transformInfoObjectConfigData.jf_UNCRYPTED_EXTENSION, $transformInfoObjectConfigData.jf_ENCRYPTED_EXTENSION).get_1($abPath);
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($data);
        my $taxNameNodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::business::user::commerce::money::tax::components::TaxData').jsget_NAME);
        {
            my $index = 0;
            loop (; ($index < $taxNameNodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $node = $taxNameNodeList.item_1($index);
            my $nodeList = $node.getChildNodes_0();
            if ((($nodeList).defined)) {
                my $classNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME, $nodeList);
                if ((($classNameNode).defined)) {
                    my $className = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($classNameNode);
                    return JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_2($abeClientInformation, $className);
                } else {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAX)) {
                        $!jf_logUtil.putF_3('Class Node Null', self, $!jf_commonStrings.jf_GET_INSTANCE);
                    }
                }
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAX)) {
                    $!jf_logUtil.putF_3('Tax Name Node Node Children', self, $!jf_commonStrings.jf_GET_INSTANCE);
                }
            }
        }
        }
        return JR.c('org::allbinary::business::user::commerce::money::tax::modules::SimpleStateTaxModule').new.jinit_SimpleStateTaxModule_0();
    }
}


JR.register('org::allbinary::business::user::commerce::money::tax::TaxFactory', org::allbinary::business::user::commerce::money::tax::TaxFactory);


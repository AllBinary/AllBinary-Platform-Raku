# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShippingMethodsFactory;
my $jsf_ShippingMethodsFactory__SHIPPINGMETHODSFILEPATHSTRING = Any;
my $jsf_ShippingMethodsFactory__SHIPPINGMETHODSFILENAME = 'shippingMethods.xml';

class org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory is java::lang::Object {
    has $.jf_defaultShippingMethodInterface is rw = Any;
    has $.jf_document is rw = Any;
    has $.jf_shippingVector is rw = Any;

    submethod TWEAK() { $jci_ShippingMethodsFactory or org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory.jclinit; }

    method jclinit() {
        return if $jci_ShippingMethodsFactory;
        $jci_ShippingMethodsFactory = True;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $sep = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR;
        $stringBuffer.append_1($sep);
        $stringBuffer.append_1('generic');
        $stringBuffer.append_1($sep);
        $stringBuffer.append_1('shipping');
        $stringBuffer.append_1($sep);
        $jsf_ShippingMethodsFactory__SHIPPINGMETHODSFILEPATHSTRING = $stringBuffer.toString_0();
    }
    method jsget_SHIPPINGMETHODSFILEPATHSTRING() is rw { $jci_ShippingMethodsFactory or org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory.jclinit; $jsf_ShippingMethodsFactory__SHIPPINGMETHODSFILEPATHSTRING }
    method jsget_SHIPPINGMETHODSFILENAME() is rw { $jci_ShippingMethodsFactory or org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory.jclinit; $jsf_ShippingMethodsFactory__SHIPPINGMETHODSFILENAME }

    method initFields_ShippingMethodsFactory() {
        self;
    }
    
    method jinit_ShippingMethodsFactory_2($abeClientInformation is copy, $storeFrontInterface is copy) {
        self.jinit_Object_0();
        self.initFields_ShippingMethodsFactory();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $sep = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR;
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
        $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
        $stringBuffer.append_1($storeFrontInterface.getName_0());
        $stringBuffer.append_1($sep);
        $stringBuffer.append_1($jsf_ShippingMethodsFactory__SHIPPINGMETHODSFILEPATHSTRING);
        my $abPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), $jsf_ShippingMethodsFactory__SHIPPINGMETHODSFILENAME);
        my $data = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_ENCRYPTED_EXTENSION).get_1($abPath);
        $!jf_document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($data);
        $!jf_shippingVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $nodeList = $!jf_document.getElementsByTagName_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodsData').jsget_NAME);
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $node = $nodeList.item_1($index);
            my $shippingMethodNodeChildren = $node.getChildNodes_0();
            my $shippingMethodNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME, $shippingMethodNodeChildren);
            my $classNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME, $shippingMethodNameNode.getChildNodes_0());
            my $shippingMethodClassName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($classNameNode);
            my $shippingMethodInterface = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_2($abeClientInformation, $shippingMethodClassName);
            $!jf_shippingVector.add_1($shippingMethodInterface);
            my $defaultShippingMethodNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_DEFAULT, $shippingMethodNameNode.getChildNodes_0());
            my $defaultShippingMethodNameNodeValue = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($defaultShippingMethodNameNode);
            if (((($defaultShippingMethodNameNodeValue).defined) && ($defaultShippingMethodNameNodeValue.compareTo_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_DEFAULT) == 0))) {
                $!jf_defaultShippingMethodInterface = $shippingMethodInterface;
            }
        }
        }
        if (($!jf_shippingVector.size_0() < 1)) {
            $!jf_defaultShippingMethodInterface = JR.c('org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModuleView').new.jinit_BasicWeightShippingModuleView_0();
            $!jf_shippingVector.add_1($!jf_defaultShippingMethodInterface);
            $!jf_shippingVector.add_1(JR.c('org::allbinary::business::user::commerce::shipping::modules::NoShippingModuleView').new.jinit_NoShippingModuleView_0());
        }
        self;
    }
    method getInstance_0() {
        return $!jf_shippingVector;
    }
    method getDefaultInstance_0() {
        return $!jf_defaultShippingMethodInterface;
    }
}


JR.register('org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory', org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory);


# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentTypeUtil;
my $jsf_PaymentTypeUtil__instance = Any;

class org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_PAYMENTGATEWAYFILEPATHSTRING is rw = Any;
    has $.jf_SHIPPINGMETHODSFILENAME is rw = Any;
    has $.jf_defaultName is rw = Any;
    has $.jf_paymentTypeVector is rw = Any;

    submethod TWEAK() { $jci_PaymentTypeUtil or org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil.jclinit; }

    method jclinit() {
        return if $jci_PaymentTypeUtil;
        $jci_PaymentTypeUtil = True;
        $jsf_PaymentTypeUtil__instance = JR.c('org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil').new.jinit_PaymentTypeUtil_0();
    }
    method jsget_instance() is rw { $jci_PaymentTypeUtil or org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil.jclinit; $jsf_PaymentTypeUtil__instance }

    method initFields_PaymentTypeUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_SHIPPINGMETHODSFILENAME = 'paymentGatewayTypes.xml';
        $!jf_defaultName = Any;
        $!jf_paymentTypeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    
    method getInstance_0() {
        $jci_PaymentTypeUtil or org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil.jclinit;
        return $jsf_PaymentTypeUtil__instance;
    }
    method jinit_PaymentTypeUtil_0() {
        self.jinit_Object_0();
        self.initFields_PaymentTypeUtil();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $sep = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR;
        $stringBuffer.append_1($sep);
        $stringBuffer.append_1('generic');
        $stringBuffer.append_1($sep);
        $stringBuffer.append_1('user');
        $stringBuffer.append_1($sep);
        $stringBuffer.append_1('commerce');
        $stringBuffer.append_1($sep);
        $stringBuffer.append_1('money');
        $stringBuffer.append_1($sep);
        $stringBuffer.append_1('payment');
        $stringBuffer.append_1($sep);
        $stringBuffer.append_1('gateway');
        $stringBuffer.append_1($sep);
        $!jf_PAYMENTGATEWAYFILEPATHSTRING = $stringBuffer.toString_0();
        self;
    }
    method add_1($paymentType is copy) {
        $!jf_paymentTypeVector.add_1($paymentType);
    }
    method get_1($paymentTypeString is copy) {
        my $size = $!jf_paymentTypeVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $paymentType = $!jf_paymentTypeVector.get_1($i);
            if (($paymentType.getBasicPaymentType_0().getName_0().compareTo_1($paymentTypeString) == 0)) {
                return $paymentType;
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Unknown PaymentType: ') ~ JR.s($paymentTypeString))));
    }
    method initDefault_1($storeName is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENT)) {
            $!jf_logUtil.putF_3((JR.s('initDefault Payment: ') ~ JR.s($!jf_defaultName)), self, 'initDefault');
        }
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_defaultName)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
            $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
            $stringBuffer.append_1($storeName);
            $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
            $stringBuffer.append_1($!jf_PAYMENTGATEWAYFILEPATHSTRING);
            my $abPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), $!jf_SHIPPINGMETHODSFILENAME);
            my $data = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_ENCRYPTED_EXTENSION).get_1($abPath);
            my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($data);
            my $nodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewaysData').jsget_NAME);
            {
                my $index = 0;
                loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                my $node = $nodeList.item_1($index);
                my $defaultPaymentGatewayNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT, $node.getChildNodes_0());
                my $defaultPaymentGatewayNodeValue = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($defaultPaymentGatewayNode);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENT)) {
                    $!jf_logUtil.putF_3((JR.s('DefaultPaymentGatewayNodeValue: ') ~ JR.s($defaultPaymentGatewayNodeValue)), self, 'initDefault');
                }
                if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($defaultPaymentGatewayNodeValue))) {
                    $!jf_defaultName = $defaultPaymentGatewayNodeValue;
                }
            }
            }
        }
    }
    method getDefault_1($storeName is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENT)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getDefault');
        }
        self.initDefault_1($storeName);
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_defaultName))) {
            return self.get_1($!jf_defaultName);
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Default: ') ~ JR.s($!jf_defaultName))));
    }
    method isContain_1($paymentType is copy) {
        return $!jf_paymentTypeVector.contains_1($paymentType);
    }
    method difference_1($a_PaymentTypeVector is copy) {
        my $diff = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $!jf_paymentTypeVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $paymentType = $!jf_paymentTypeVector.get_1($i);
            if ((!$a_PaymentTypeVector.contains_1($paymentType))) {
                $diff.add_1($paymentType);
            }
        }
        }
        return $diff;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil', org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil);


# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::money::payment::PaymentInterface;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_Payment;

class org::allbinary::business::user::commerce::money::payment::Payment is java::lang::Object does org::allbinary::business::user::commerce::money::payment::PaymentInterface does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_name is rw = Any;
    has $.jf_expiration is rw = Any;
    has $.jf_encryption is rw = Any;
    has $.jf_number is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_type is rw = Any;
    has $.jf_tenderType is rw = Any;
    has $.jf_transactionType is rw = Any;
    has $.jf_aba is rw = Any;
    has $.jf_account is rw = Any;
    has $.jf_accountType is rw = Any;
    has $.jf_authorizationCode is rw = Any;
    has $.jf_checkNumber is rw = Any;
    has $.jf_checkType is rw = Any;
    has $.jf_driversLicense is rw = Any;
    has $.jf_magneticInkCheckReader is rw = Any;
    has $.jf_isDefault is rw = False;

    submethod TWEAK() { $jci_Payment or org::allbinary::business::user::commerce::money::payment::Payment.jclinit; }

    method jclinit() {
        return if $jci_Payment;
        $jci_Payment = True;
    }

    method initFields_Payment() {
        $!jf_isDefault = False;
        self;
    }
    multi method jinit_Payment_1($payment is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_Payment();
        $!jf_name = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NAME);
        $!jf_type = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TYPE);
        $!jf_expiration = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_EXPIRATION);
        $!jf_encryption = $payment.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENCRYPTION);
        $!jf_number = JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1($!jf_encryption.intValue_0()).decrypt_1($payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NUMBER));
        $!jf_id = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ID);
        my $def = $payment.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT);
        if (((($def).defined) && ($def.compareTo_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT) == 0))) {
            $!jf_isDefault = True;
        } else {
            $!jf_isDefault = False;
        }
        $!jf_tenderType = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TENDERTYPE);
        $!jf_transactionType = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TRANSACTIONTYPE);
        $!jf_aba = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ABA);
        $!jf_account = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ACCOUNT);
        $!jf_accountType = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ACCOUNTTYPE);
        $!jf_authorizationCode = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_AUTHORIZATIONCODE);
        $!jf_checkNumber = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_CHECKNUMBER);
        $!jf_checkType = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_CHECKTYPE);
        $!jf_driversLicense = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_DRIVERSLICENSE);
        $!jf_magneticInkCheckReader = $payment.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_MAGNETICINKCHECKREADER);
        self;
    }
    multi method jinit_Payment_1($request is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::ServletRequest')) }) {
        self.jinit_Object_0();
        self.initFields_Payment();
        $!jf_name = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NAME);
        $!jf_type = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TYPE);
        $!jf_expiration = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_EXPIRATION);
        $!jf_number = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NUMBER);
        $!jf_tenderType = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TENDERTYPE);
        $!jf_transactionType = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TRANSACTIONTYPE);
        $!jf_aba = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ABA);
        $!jf_account = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ACCOUNT);
        $!jf_accountType = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ACCOUNTTYPE);
        $!jf_authorizationCode = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_AUTHORIZATIONCODE);
        $!jf_checkNumber = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_CHECKNUMBER);
        $!jf_checkType = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_CHECKTYPE);
        $!jf_driversLicense = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_DRIVERSLICENSE);
        $!jf_magneticInkCheckReader = $request.getParameter_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_MAGNETICINKCHECKREADER);
        self;
    }
    method jinit_Payment_0() {
        self.jinit_Object_0();
        self.initFields_Payment();
        self;
    }
    method isValid_0() {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $aFalse = False;
        if (((!($!jf_name).defined) || ($!jf_name.compareTo_1($stringUtil.jf_EMPTY_STRING) == 0))) {
            return $aFalse;
        }
        if (((!($!jf_type).defined) || ($!jf_type.compareTo_1($stringUtil.jf_EMPTY_STRING) == 0))) {
            return $aFalse;
        }
        if (((!($!jf_expiration).defined) || ($!jf_expiration.compareTo_1($stringUtil.jf_EMPTY_STRING) == 0))) {
            return $aFalse;
        }
        if (((!($!jf_number).defined) || ($!jf_number.compareTo_1($stringUtil.jf_EMPTY_STRING) == 0))) {
            return $aFalse;
        }
        if (($!jf_number.length_0() > JR.c('org::allbinary::business::user::commerce::money::payment::types::CreditCardType').jsget_MAXLEN)) {
            return $aFalse;
        }
        return True;
    }
    method setTenderType_1($value is copy) {
        $!jf_tenderType = $value;
    }
    method setTransactionType_1($value is copy) {
        $!jf_transactionType = $value;
    }
    method setAuthorizationCode_1($value is copy) {
        $!jf_authorizationCode = $value;
    }
    method setCheckType_1($value is copy) {
        $!jf_checkType = $value;
    }
    method setCheckNumber_1($value is copy) {
        $!jf_checkNumber = $value;
    }
    method setDriversLicense_1($value is copy) {
        $!jf_driversLicense = $value;
    }
    method setMagneticInkCheckReader_1($value is copy) {
        $!jf_magneticInkCheckReader = $value;
    }
    method setAba_1($value is copy) {
        $!jf_aba = $value;
    }
    method setAccountType_1($value is copy) {
        $!jf_accountType = $value;
    }
    method setName_1($value is copy) {
        $!jf_name = $value;
    }
    method setType_1($value is copy) {
        $!jf_type = $value;
    }
    method setExpiration_1($value is copy) {
        $!jf_expiration = $value;
    }
    method setNumber_1($value is copy) {
        $!jf_number = $value;
    }
    method getId_0() {
        return $!jf_id;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getType_0() {
        return $!jf_type;
    }
    method getExpiration_0() {
        return $!jf_expiration;
    }
    method getEncryption_0() {
        return $!jf_encryption;
    }
    method getNumber_0() {
        return $!jf_number;
    }
    method getTenderType_0() {
        return $!jf_tenderType;
    }
    method getTransactionType_0() {
        return $!jf_transactionType;
    }
    method getAba_0() {
        return $!jf_aba;
    }
    method getAccount_0() {
        return $!jf_account;
    }
    method getAccountType_0() {
        return $!jf_accountType;
    }
    method getAuthorizationCode_0() {
        return $!jf_authorizationCode;
    }
    method getCheckNumber_0() {
        return $!jf_checkNumber;
    }
    method getCheckType_0() {
        return $!jf_checkType;
    }
    method getDriversLicense_0() {
        return $!jf_driversLicense;
    }
    method getMagneticInkCheckReader_0() {
        return $!jf_magneticInkCheckReader;
    }
    method getLastFour_0() {
        if ((($!jf_number.length_0() > JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_MIN) && ($!jf_number.length_0() <= JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_MAX))) {
            return $!jf_number.substring_1(JR.i32($!jf_number.length_0() - 4));
        } else {
            return 'Invalid #';
        }
    }
    method isDefault_0() {
        return $!jf_isDefault;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NAME, $!jf_name);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TYPE, $!jf_type);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_EXPIRATION, $!jf_expiration);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_NUMBER, self.getLastFour_0());
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TENDERTYPE, $!jf_tenderType);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_TRANSACTIONTYPE, $!jf_transactionType);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ABA, $!jf_aba);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ACCOUNT, $!jf_account);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ACCOUNTTYPE, $!jf_accountType);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_AUTHORIZATIONCODE, $!jf_authorizationCode);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_CHECKNUMBER, $!jf_checkNumber);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_DRIVERSLICENSE, $!jf_driversLicense);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_MAGNETICINKCHECKREADER, $!jf_magneticInkCheckReader);
        if ($!jf_isDefault) {
            $hashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT, JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT);
        } else {
            $hashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_DEFAULT, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        }
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $hashMap = self.toHashMap_0();
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_PAYMENT, $hashMap);
        return $node;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method view_0() {
        return Any;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method validationInfo_0() {
        return Any;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::Payment', org::allbinary::business::user::commerce::money::payment::Payment);


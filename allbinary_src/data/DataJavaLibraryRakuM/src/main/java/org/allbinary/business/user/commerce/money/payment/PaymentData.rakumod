# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentData;
my $jsf_PaymentData__MIN = 4;
my $jsf_PaymentData__MAX = 19;
my $jsf_PaymentData__ADDNEW = 'Add New Payment';
my $jsf_PaymentData__VIEW = 'View Payment';
my $jsf_PaymentData__SELECT = 'Select Payment';
my $jsf_PaymentData__CHANGE = 'Change Payment';
my $jsf_PaymentData__PAYMENT = 'PAYMENT';
my $jsf_PaymentData__METHOD = 'PAYMENT_METHOD';
my $jsf_PaymentData__ID = 'PAYMENT_ID';
my $jsf_PaymentData__NUMBER = 'PAYMENT_NUMBER';
my $jsf_PaymentData__NAME = 'PAYMENT_NAME';
my $jsf_PaymentData__TYPE = 'PAYMENT_TYPE';
my $jsf_PaymentData__EXPIRATION = 'PAYMENT_EXPIRATION';
my $jsf_PaymentData__TENDERTYPE = 'PAYMENT_TENDERTYPE';
my $jsf_PaymentData__TRANSACTIONTYPE = 'PAYMENT_TRANSACTIONTYPE';
my $jsf_PaymentData__ABA = 'PAYMENT_ABA';
my $jsf_PaymentData__ACCOUNT = 'PAYMENT_ACCOUNT';
my $jsf_PaymentData__ACCOUNTTYPE = 'PAYMENT_ACCOUNTTYPE';
my $jsf_PaymentData__AUTHORIZATIONCODE = 'PAYMENT_AUTHORIZATIONCODE';
my $jsf_PaymentData__CHECKNUMBER = 'PAYMENT_CHECKNUMBER';
my $jsf_PaymentData__CHECKTYPE = 'PAYMENT_CHECKTYPE';
my $jsf_PaymentData__DRIVERSLICENSE = 'PAYMENT_DRIVERSLICENSE';
my $jsf_PaymentData__MAGNETICINKCHECKREADER = 'PAYMENT_MAGNETICINKCHECKREADER';

class org::allbinary::business::user::commerce::money::payment::PaymentData is java::lang::Object {

    submethod TWEAK() { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; }

    method jclinit() {
        return if $jci_PaymentData;
        $jci_PaymentData = True;
    }
    method jsget_MIN() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__MIN }
    method jsget_MAX() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__MAX }
    method jsget_ADDNEW() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__ADDNEW }
    method jsget_VIEW() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__VIEW }
    method jsget_SELECT() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__SELECT }
    method jsget_CHANGE() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__CHANGE }
    method jsget_PAYMENT() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__PAYMENT }
    method jsget_METHOD() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__METHOD }
    method jsget_ID() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__ID }
    method jsget_NUMBER() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__NUMBER }
    method jsget_NAME() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__NAME }
    method jsget_TYPE() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__TYPE }
    method jsget_EXPIRATION() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__EXPIRATION }
    method jsget_TENDERTYPE() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__TENDERTYPE }
    method jsget_TRANSACTIONTYPE() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__TRANSACTIONTYPE }
    method jsget_ABA() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__ABA }
    method jsget_ACCOUNT() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__ACCOUNT }
    method jsget_ACCOUNTTYPE() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__ACCOUNTTYPE }
    method jsget_AUTHORIZATIONCODE() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__AUTHORIZATIONCODE }
    method jsget_CHECKNUMBER() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__CHECKNUMBER }
    method jsget_CHECKTYPE() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__CHECKTYPE }
    method jsget_DRIVERSLICENSE() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__DRIVERSLICENSE }
    method jsget_MAGNETICINKCHECKREADER() is rw { $jci_PaymentData or org::allbinary::business::user::commerce::money::payment::PaymentData.jclinit; $jsf_PaymentData__MAGNETICINKCHECKREADER }

    method initFields_PaymentData() {
        self;
    }

    method jinit_PaymentData_0() {
        self.jinit_Object_0();
        self.initFields_PaymentData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::PaymentData', org::allbinary::business::user::commerce::money::payment::PaymentData);


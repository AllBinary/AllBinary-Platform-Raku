# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction
use v6.d;
need JR;
need java::lang::Object;
my $jci_PaymentTransactionKeysFactory;
my $jsf_PaymentTransactionKeysFactory__instance = Any;

class org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory is java::lang::Object {
    has $.jf_TRXTYPE is rw = Any;
    has $.jf_TENDER is rw = Any;
    has $.jf_ACCT is rw = Any;
    has $.jf_EXPDATE is rw = Any;
    has $.jf_AMT is rw = Any;
    has $.jf_AUTHCODE is rw = Any;
    has $.jf_MICR is rw = Any;
    has $.jf_CHECKNUM is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_STREET is rw = Any;
    has $.jf_CITY is rw = Any;
    has $.jf_STATE is rw = Any;
    has $.jf_ZIP is rw = Any;
    has $.jf_DL is rw = Any;
    has $.jf_EMAIL is rw = Any;
    has $.jf_COMMENT1 is rw = Any;
    has $.jf_COMMENT2 is rw = Any;
    has $.jf_ORIGID is rw = Any;
    has $.jf_PONUM is rw = Any;
    has $.jf_DESC is rw = Any;
    has $.jf_DESC1TO4 is rw = Any;
    has $.jf_INVNUM is rw = Any;
    has $.jf_SHIPTOZIP is rw = Any;
    has $.jf_SWIPE is rw = Any;
    has $.jf_TAXAMT is rw = Any;
    has $.jf_COMMCARD is rw = Any;
    has $.jf_DUTYAMT is rw = Any;
    has $.jf_FRIEGHTAMT is rw = Any;
    has $.jf_ORDERDATE is rw = Any;
    has $.jf_TAXEXEMPT is rw = Any;
    has $.jf_COUNTRYCODE is rw = Any;
    has $.jf_CUSTCODE is rw = Any;
    has $.jf_CVV2 is rw = Any;
    has $.jf_ABA is rw = Any;
    has $.jf_ACCTTYPE is rw = Any;
    has $.jf_DISCOUNT is rw = Any;
    has $.jf_FIRSTNAME is rw = Any;
    has $.jf_LASTNAME is rw = Any;
    has $.jf_SHIPFROMZIP is rw = Any;
    has $.jf_PRENOTE is rw = Any;
    has $.jf_CHKTYPE is rw = Any;
    has $.jf_DOB is rw = Any;
    has $.jf_PHONENUM is rw = Any;
    has $.jf_SS is rw = Any;
    has $.jf_COMPANYNAME is rw = Any;
    has $.jf_COUNTRY is rw = Any;
    has $.jf_FREIGHTAMT is rw = Any;
    has $.jf_SHIPTOCITY is rw = Any;
    has $.jf_SHIPTOFIRSTNAME is rw = Any;
    has $.jf_SHIPTOLASTNAME is rw = Any;
    has $.jf_SHIPTOSTATE is rw = Any;
    has $.jf_SHIPTOSTREET is rw = Any;
    has $.jf_SPECIAL1 is rw = Any;
    has $.jf_SPECIAL2 is rw = Any;
    has $.jf_SPECIAL3 is rw = Any;
    has $.jf_PARTNER is rw = Any;
    has $.jf_VENDOR is rw = Any;
    has $.jf_USER is rw = Any;
    has $.jf_PWD is rw = Any;
    has $.jf_CHKNUM is rw = Any;
    has $.jf_AVSADDR is rw = Any;
    has $.jf_AVSZIP is rw = Any;
    has $.jf_PNREF is rw = Any;
    has $.jf_RESPMSG is rw = Any;
    has $.jf_RESULT is rw = Any;
    has $.jf_ORIGRESULT is rw = Any;
    has $.jf_STATUS is rw = Any;
    has $.jf_FRAUDCODE is rw = Any;
    has $.jf_FRAUDMSG is rw = Any;
    has $.jf_ERRCODE is rw = Any;
    has $.jf_SCORE is rw = Any;
    has $.jf_REASON1 is rw = Any;
    has $.jf_REASON2 is rw = Any;
    has $.jf_REASON3 is rw = Any;
    has $.jf_EXCEPTION1 is rw = Any;
    has $.jf_EXCEPTION2 is rw = Any;
    has $.jf_EXCEPTION3 is rw = Any;
    has $.jf_EXCEPTION4 is rw = Any;
    has $.jf_EXCEPTION5 is rw = Any;
    has $.jf_EXCEPTION6 is rw = Any;
    has $.jf_EXCEPTION7 is rw = Any;

    submethod TWEAK() { $jci_PaymentTransactionKeysFactory or org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory.jclinit; }

    method jclinit() {
        return if $jci_PaymentTransactionKeysFactory;
        $jci_PaymentTransactionKeysFactory = True;
        $jsf_PaymentTransactionKeysFactory__instance = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').new.jinit_PaymentTransactionKeysFactory_0();
    }
    method jsget_instance() is rw { $jci_PaymentTransactionKeysFactory or org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory.jclinit; $jsf_PaymentTransactionKeysFactory__instance }

    method initFields_PaymentTransactionKeysFactory() {
        $!jf_TRXTYPE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('TRXTYPE');
        $!jf_TENDER = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('TENDER');
        $!jf_ACCT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('ACCT');
        $!jf_EXPDATE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('EXPDATE');
        $!jf_AMT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('AMT');
        $!jf_AUTHCODE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('AUTHCODE');
        $!jf_MICR = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('MICR');
        $!jf_CHECKNUM = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('CHECKNUM');
        $!jf_NAME = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('NAME');
        $!jf_STREET = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('STREET');
        $!jf_CITY = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('CITY');
        $!jf_STATE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('STATE');
        $!jf_ZIP = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('ZIP');
        $!jf_DL = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('DL');
        $!jf_EMAIL = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('EMAIL');
        $!jf_COMMENT1 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('COMMENT1');
        $!jf_COMMENT2 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('COMMENT2');
        $!jf_ORIGID = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('ORIGID');
        $!jf_PONUM = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('PONUM');
        $!jf_DESC = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('PaymentTransactionDESC');
        $!jf_DESC1TO4 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('DESC1TO4');
        $!jf_INVNUM = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('INVNUM');
        $!jf_SHIPTOZIP = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SHIPTOZIP');
        $!jf_SWIPE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SWIPE');
        $!jf_TAXAMT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('TAXAMT');
        $!jf_COMMCARD = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('COMMCARD');
        $!jf_DUTYAMT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('DUTYAMT');
        $!jf_FRIEGHTAMT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('FRIEGHTAMT');
        $!jf_ORDERDATE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('ORDERDATE');
        $!jf_TAXEXEMPT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('TAXEXEMPT');
        $!jf_COUNTRYCODE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('COUNTRYCODE');
        $!jf_CUSTCODE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('CUSTCODE');
        $!jf_CVV2 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('CVV2');
        $!jf_ABA = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('ABA');
        $!jf_ACCTTYPE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('ACCTTYPE');
        $!jf_DISCOUNT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('DISCOUNT');
        $!jf_FIRSTNAME = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('FIRSTNAME');
        $!jf_LASTNAME = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('LASNAME');
        $!jf_SHIPFROMZIP = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SHIPFROMZIP');
        $!jf_PRENOTE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('PRENOTE');
        $!jf_CHKTYPE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('CHKTYPE');
        $!jf_DOB = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('DOB');
        $!jf_PHONENUM = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('PHONENUM');
        $!jf_SS = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SS');
        $!jf_COMPANYNAME = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('COMPANYNAME');
        $!jf_COUNTRY = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('COUNTRY');
        $!jf_FREIGHTAMT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('FREIGHTAMT');
        $!jf_SHIPTOCITY = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SHIPTOCITY');
        $!jf_SHIPTOFIRSTNAME = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SHIPTOFIRSTNAME');
        $!jf_SHIPTOLASTNAME = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SHIPTOLASTNAME');
        $!jf_SHIPTOSTATE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SHIPTOSTATE');
        $!jf_SHIPTOSTREET = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SHIPTOSTREET');
        $!jf_SPECIAL1 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SPECIAL1');
        $!jf_SPECIAL2 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SPECIAL2');
        $!jf_SPECIAL3 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SPECIAL3');
        $!jf_PARTNER = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('PARTNER');
        $!jf_VENDOR = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('VENDOR');
        $!jf_USER = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('USER');
        $!jf_PWD = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('PWD');
        $!jf_CHKNUM = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('CHKNUM');
        $!jf_AVSADDR = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('AVSADDR');
        $!jf_AVSZIP = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('AVSZIP');
        $!jf_PNREF = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('PNREF');
        $!jf_RESPMSG = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('RESPMSG');
        $!jf_RESULT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('RESULT');
        $!jf_ORIGRESULT = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('ORIGRESULT');
        $!jf_STATUS = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('STATUS');
        $!jf_FRAUDCODE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('FRAUDCODE');
        $!jf_FRAUDMSG = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('FRAUDMSG');
        $!jf_ERRCODE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('ERRCODE');
        $!jf_SCORE = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('SCORE');
        $!jf_REASON1 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('REASON1');
        $!jf_REASON2 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('REASON2');
        $!jf_REASON3 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('REASON3');
        $!jf_EXCEPTION1 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('EXCEPTION1');
        $!jf_EXCEPTION2 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('EXCEPTION2');
        $!jf_EXCEPTION3 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('EXCEPTION3');
        $!jf_EXCEPTION4 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('EXCEPTION4');
        $!jf_EXCEPTION5 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('EXCEPTION5');
        $!jf_EXCEPTION6 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('EXCEPTION6');
        $!jf_EXCEPTION7 = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeys').new.jinit_PaymentTransactionKeys_1('EXCEPTION7');
        self;
    }

    method jinit_PaymentTransactionKeysFactory_0() {
        self.jinit_Object_0();
        self.initFields_PaymentTransactionKeysFactory();
        self;
    }
    method getInstance_0() {
        $jci_PaymentTransactionKeysFactory or org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory.jclinit;
        return $jsf_PaymentTransactionKeysFactory__instance;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory', org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory);


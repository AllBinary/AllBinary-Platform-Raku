# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet
use v6.d;
need JR;
need java::lang::Object;
my $jci_AuthorizeNetData;
my $jsf_AuthorizeNetData__X_LOGIN = 'x_login';
my $jsf_AuthorizeNetData__X_TRAN_KEY = 'x_tran_key';
my $jsf_AuthorizeNetData__X_VERSION = 'x_version';
my $jsf_AuthorizeNetData__X_TEST_REQUEST = 'x_test_request';
my $jsf_AuthorizeNetData__X_RELAY_RESPONSE = 'x_relay_response';
my $jsf_AuthorizeNetData__X_DUPLICATE_WINDOW = 'x_duplicate_window';
my $jsf_AuthorizeNetData__X_FIRST_NAME = 'x_first_name';
my $jsf_AuthorizeNetData__X_LAST_NAME = 'x_last_name';
my $jsf_AuthorizeNetData__X_COMPANY = 'x_company';
my $jsf_AuthorizeNetData__X_ADDRESS = 'x_address';
my $jsf_AuthorizeNetData__X_CITY = 'x_city';
my $jsf_AuthorizeNetData__X_STATE = 'x_state';
my $jsf_AuthorizeNetData__X_ZIP = 'x_zip';
my $jsf_AuthorizeNetData__X_COUNTRY = 'x_country';
my $jsf_AuthorizeNetData__X_PHONE = 'x_phone';
my $jsf_AuthorizeNetData__X_FAX = 'x_fax';
my $jsf_AuthorizeNetData__X_CUST_ID = 'x_cust_id';
my $jsf_AuthorizeNetData__X_CUSTOMER_IP = 'x_customer_ip';
my $jsf_AuthorizeNetData__X_CUSTOMER_TAX_ID = 'x_customer_tax_id';
my $jsf_AuthorizeNetData__X_EMAIL_CUSTOMER = 'x_email_customer';
my $jsf_AuthorizeNetData__X_EMAIL = 'x_email';
my $jsf_AuthorizeNetData__X_EMAIL_MERCHANT = 'x_email_merchant';
my $jsf_AuthorizeNetData__X_INVOICE_NUM = 'x_invoice_num';
my $jsf_AuthorizeNetData__X_DESCRIPTION = 'x_description';
my $jsf_AuthorizeNetData__X_SHIP_TO_FIRST_NAME = 'x_ship_to_first_name';
my $jsf_AuthorizeNetData__X_SHIP_TO_LAST_NAME = 'x_ship_to_last_name';
my $jsf_AuthorizeNetData__X_SHIP_TO_COMPANY = 'x_ship_to_company';
my $jsf_AuthorizeNetData__X_SHIP_TO_ADDRESS = 'x_ship_to_address';
my $jsf_AuthorizeNetData__X_SHIP_TO_CITY = 'x_ship_to_city';
my $jsf_AuthorizeNetData__X_SHIP_TO_STATE = 'x_ship_to_state';
my $jsf_AuthorizeNetData__X_SHIP_TO_ZIP = 'x_ship_to_zip';
my $jsf_AuthorizeNetData__X_SHIP_TO_COUNTRY = 'x_ship_to_country';
my $jsf_AuthorizeNetData__X_AMOUNT = 'x_amount';
my $jsf_AuthorizeNetData__X_CURRENCY_CODE = 'x_currency_code';
my $jsf_AuthorizeNetData__X_METHOD = 'x_method';
my $jsf_AuthorizeNetData__X_TYPE = 'x_type';
my $jsf_AuthorizeNetData__X_RECURRING_BILLING = 'x_recurring_billing';
my $jsf_AuthorizeNetData__X_BANK_ABA_CODE = 'x_bank_aba_code';
my $jsf_AuthorizeNetData__X_BANK_ACCT_NUM = 'x_bank_acct_num';
my $jsf_AuthorizeNetData__X_BANK_ACCT_TYPE = 'x_bank_acct_type';
my $jsf_AuthorizeNetData__X_BANK_NAME = 'x_bank_name';
my $jsf_AuthorizeNetData__X_BANK_ACCT_NAME = 'x_bank_acct_name';
my $jsf_AuthorizeNetData__X_ECHECK_TYPE = 'x_echeck_type';
my $jsf_AuthorizeNetData__X_CARD_NUM = 'x_card_num';
my $jsf_AuthorizeNetData__X_EXP_DATE = 'x_exp_date';
my $jsf_AuthorizeNetData__X_CARD_CODE = 'x_card_code';
my $jsf_AuthorizeNetData__X_TRANS_ID = 'x_trans_id';
my $jsf_AuthorizeNetData__X_AUTH_CODE = 'x_auth_code';
my $jsf_AuthorizeNetData__X_PO_NUM = 'x_po_num';
my $jsf_AuthorizeNetData__X_TAX = 'x_tax';
my $jsf_AuthorizeNetData__X_TAX_EXEMPT = 'x_tax_exempt';
my $jsf_AuthorizeNetData__X_FREIGHT = 'x_freight';
my $jsf_AuthorizeNetData__X_DUTY = 'x_duty';

class org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData is java::lang::Object {

    submethod TWEAK() { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; }

    method jclinit() {
        return if $jci_AuthorizeNetData;
        $jci_AuthorizeNetData = True;
    }
    method jsget_X_LOGIN() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_LOGIN }
    method jsget_X_TRAN_KEY() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_TRAN_KEY }
    method jsget_X_VERSION() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_VERSION }
    method jsget_X_TEST_REQUEST() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_TEST_REQUEST }
    method jsget_X_RELAY_RESPONSE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_RELAY_RESPONSE }
    method jsget_X_DUPLICATE_WINDOW() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_DUPLICATE_WINDOW }
    method jsget_X_FIRST_NAME() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_FIRST_NAME }
    method jsget_X_LAST_NAME() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_LAST_NAME }
    method jsget_X_COMPANY() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_COMPANY }
    method jsget_X_ADDRESS() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_ADDRESS }
    method jsget_X_CITY() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_CITY }
    method jsget_X_STATE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_STATE }
    method jsget_X_ZIP() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_ZIP }
    method jsget_X_COUNTRY() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_COUNTRY }
    method jsget_X_PHONE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_PHONE }
    method jsget_X_FAX() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_FAX }
    method jsget_X_CUST_ID() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_CUST_ID }
    method jsget_X_CUSTOMER_IP() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_CUSTOMER_IP }
    method jsget_X_CUSTOMER_TAX_ID() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_CUSTOMER_TAX_ID }
    method jsget_X_EMAIL_CUSTOMER() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_EMAIL_CUSTOMER }
    method jsget_X_EMAIL() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_EMAIL }
    method jsget_X_EMAIL_MERCHANT() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_EMAIL_MERCHANT }
    method jsget_X_INVOICE_NUM() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_INVOICE_NUM }
    method jsget_X_DESCRIPTION() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_DESCRIPTION }
    method jsget_X_SHIP_TO_FIRST_NAME() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_SHIP_TO_FIRST_NAME }
    method jsget_X_SHIP_TO_LAST_NAME() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_SHIP_TO_LAST_NAME }
    method jsget_X_SHIP_TO_COMPANY() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_SHIP_TO_COMPANY }
    method jsget_X_SHIP_TO_ADDRESS() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_SHIP_TO_ADDRESS }
    method jsget_X_SHIP_TO_CITY() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_SHIP_TO_CITY }
    method jsget_X_SHIP_TO_STATE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_SHIP_TO_STATE }
    method jsget_X_SHIP_TO_ZIP() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_SHIP_TO_ZIP }
    method jsget_X_SHIP_TO_COUNTRY() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_SHIP_TO_COUNTRY }
    method jsget_X_AMOUNT() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_AMOUNT }
    method jsget_X_CURRENCY_CODE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_CURRENCY_CODE }
    method jsget_X_METHOD() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_METHOD }
    method jsget_X_TYPE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_TYPE }
    method jsget_X_RECURRING_BILLING() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_RECURRING_BILLING }
    method jsget_X_BANK_ABA_CODE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_BANK_ABA_CODE }
    method jsget_X_BANK_ACCT_NUM() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_BANK_ACCT_NUM }
    method jsget_X_BANK_ACCT_TYPE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_BANK_ACCT_TYPE }
    method jsget_X_BANK_NAME() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_BANK_NAME }
    method jsget_X_BANK_ACCT_NAME() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_BANK_ACCT_NAME }
    method jsget_X_ECHECK_TYPE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_ECHECK_TYPE }
    method jsget_X_CARD_NUM() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_CARD_NUM }
    method jsget_X_EXP_DATE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_EXP_DATE }
    method jsget_X_CARD_CODE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_CARD_CODE }
    method jsget_X_TRANS_ID() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_TRANS_ID }
    method jsget_X_AUTH_CODE() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_AUTH_CODE }
    method jsget_X_PO_NUM() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_PO_NUM }
    method jsget_X_TAX() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_TAX }
    method jsget_X_TAX_EXEMPT() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_TAX_EXEMPT }
    method jsget_X_FREIGHT() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_FREIGHT }
    method jsget_X_DUTY() is rw { $jci_AuthorizeNetData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData.jclinit; $jsf_AuthorizeNetData__X_DUTY }

    method initFields_AuthorizeNetData() {
        self;
    }
    method jinit_AuthorizeNetData_0() {
        self.jinit_Object_0();
        self.initFields_AuthorizeNetData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData', org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::AuthorizeNetData);


# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo
use v6.d;
need JR;
need java::lang::Object;
my $jci_EchoPaymentGatewayData;
my $jsf_EchoPaymentGatewayData__TRANSACTION_TYPE = 'transaction_type';
my $jsf_EchoPaymentGatewayData__MERCHANT_ECHO_ID = 'merchant_echo_id';
my $jsf_EchoPaymentGatewayData__ORDER_TYPE = 'order_type';
my $jsf_EchoPaymentGatewayData__MERCHANT_PIN = 'merchant_pin';
my $jsf_EchoPaymentGatewayData__ISP_ECHO_ID = 'isp_echo_id';
my $jsf_EchoPaymentGatewayData__ISP_PIN = 'isp_pin';
my $jsf_EchoPaymentGatewayData__BILLING_IP_ADDRESS = 'billing_ip_address';
my $jsf_EchoPaymentGatewayData__MERCHANT_EMAIL = 'merchant_email';
my $jsf_EchoPaymentGatewayData__AUTHORIZATION = 'authorization';
my $jsf_EchoPaymentGatewayData__BILLING_PREFIX = 'billing_prefix';
my $jsf_EchoPaymentGatewayData__BILLING_NAME = 'billing_name';
my $jsf_EchoPaymentGatewayData__BILLING_FIRST_NAME = 'billing_first_name';
my $jsf_EchoPaymentGatewayData__BILLING_LAST_NAME = 'billing_last_name';
my $jsf_EchoPaymentGatewayData__BILLING_COMPANY_NAME = 'billing_company_name';
my $jsf_EchoPaymentGatewayData__BILLING_ADDRESS1 = 'billing_address1';
my $jsf_EchoPaymentGatewayData__BILLING_ADDRESS2 = 'billing_address2';
my $jsf_EchoPaymentGatewayData__BILLING_CITY = 'billing_city';
my $jsf_EchoPaymentGatewayData__BILLING_STATE = 'billing_state';
my $jsf_EchoPaymentGatewayData__BILLING_ZIP = 'billing_zip';
my $jsf_EchoPaymentGatewayData__BILLING_COUNTRY = 'billing_country';
my $jsf_EchoPaymentGatewayData__BILLING_PHONE = 'billing_phone';
my $jsf_EchoPaymentGatewayData__BILLING_FAX = 'billing_fax';
my $jsf_EchoPaymentGatewayData__BILLING_EMAIL = 'billing_email';
my $jsf_EchoPaymentGatewayData__CC_NUMBER = 'cc_number';
my $jsf_EchoPaymentGatewayData__CCEXP_MONTH = 'ccexp_month';
my $jsf_EchoPaymentGatewayData__CCEXP_YEAR = 'ccexp_year';
my $jsf_EchoPaymentGatewayData__CNP_RECURRING = 'cnp_recurring';
my $jsf_EchoPaymentGatewayData__cnp_security = 'cnp_security';
my $jsf_EchoPaymentGatewayData__COUNTER = 'counter';
my $jsf_EchoPaymentGatewayData__DEBUG = 'debug';
my $jsf_EchoPaymentGatewayData__EC_ACCOUNT = 'ec_account';
my $jsf_EchoPaymentGatewayData__EC_ACCOUNT_TYPE = 'ec_account_type';
my $jsf_EchoPaymentGatewayData__EC_ADDRESS1 = 'ec_address1';
my $jsf_EchoPaymentGatewayData__EC_ADDRESS2 = 'ec_address2';
my $jsf_EchoPaymentGatewayData__EC_BANK_NAME = 'ec_bank_name';
my $jsf_EchoPaymentGatewayData__EC_CITY = 'ec_city';
my $jsf_EchoPaymentGatewayData__EC_EMAIL = 'ec_email';
my $jsf_EchoPaymentGatewayData__EC_FIRST_NAME = 'ec_first_name';
my $jsf_EchoPaymentGatewayData__EC_ID_COUNTRY = 'ec_id_country';
my $jsf_EchoPaymentGatewayData__EC_ID_EXP_MM = 'ec_id_exp_mm';
my $jsf_EchoPaymentGatewayData__EC_ID_EXP_DD = 'ec_id_exp_dd';
my $jsf_EchoPaymentGatewayData__EC_ID_EXP_YY = 'ec_id_exp_yy';
my $jsf_EchoPaymentGatewayData__EC_ID_NUMBER = 'ec_id_number';
my $jsf_EchoPaymentGatewayData__EC_ID_STATE = 'ec_id_state';
my $jsf_EchoPaymentGatewayData__EC_ID_TYPE = 'ec_id_type';
my $jsf_EchoPaymentGatewayData__EC_LAST_NAME = 'ec_last_name';
my $jsf_EchoPaymentGatewayData__EC_BUSINESS_NAME = 'ec_BUSINESS_NAME';
my $jsf_EchoPaymentGatewayData__EC_LICENSE_NUMBER = 'ec_LICENSE_NUMBER';
my $jsf_EchoPaymentGatewayData__EC_LICENSE_STATE = 'ec_LICENSE_STATE';
my $jsf_EchoPaymentGatewayData__EC_MERCHANT_REF = 'ec_MERCHANT_REF';
my $jsf_EchoPaymentGatewayData__EC_NBDS_CODE = 'ec_NBDS_CODE';
my $jsf_EchoPaymentGatewayData__EC_OTHER_NAME = 'ec_other_name';
my $jsf_EchoPaymentGatewayData__EC_PAYEE = 'ec_payee';
my $jsf_EchoPaymentGatewayData__EC_PAYMENT_TYPE = 'ec_payment_type';
my $jsf_EchoPaymentGatewayData__EC_RT = 'ec_rt';
my $jsf_EchoPaymentGatewayData__EC_SERIAL_NUMBER = 'ec_serial_number';
my $jsf_EchoPaymentGatewayData__EC_STATE = 'ec_state';
my $jsf_EchoPaymentGatewayData__EC_TRANSACTION_DT = 'ec_transaction_dt';
my $jsf_EchoPaymentGatewayData__EC_ZIP = 'ec_zip';
my $jsf_EchoPaymentGatewayData__GRAND_TOTAL = 'grand_total';
my $jsf_EchoPaymentGatewayData__MERCHANT_TRACE_NBR = 'merchant_trace_nbr';
my $jsf_EchoPaymentGatewayData__ORDER_NUMBER = 'order_number';
my $jsf_EchoPaymentGatewayData__ORIGINAL_AMOUNT = 'original_amount';
my $jsf_EchoPaymentGatewayData__ORIGINAL_TRANDATE_MM = 'original_trandate_mm';
my $jsf_EchoPaymentGatewayData__ORIGINAL_TRANDATE_DD = 'original_trandate_dd';
my $jsf_EchoPaymentGatewayData__ORIGINAL_TRANDATE_YYYY = 'original_trandate_yyyy';
my $jsf_EchoPaymentGatewayData__ORIGINAL_REFERENCE = 'original_reference';
my $jsf_EchoPaymentGatewayData__PRODUCT_DESCRIPTION = 'product_description';
my $jsf_EchoPaymentGatewayData__PURCHASE_ORDER_NUMBER = 'purchase_order_number';
my $jsf_EchoPaymentGatewayData__SALES_TAX = 'sales_tax';

class org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData is java::lang::Object {

    submethod TWEAK() { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; }

    method jclinit() {
        return if $jci_EchoPaymentGatewayData;
        $jci_EchoPaymentGatewayData = True;
    }
    method jsget_TRANSACTION_TYPE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__TRANSACTION_TYPE }
    method jsget_MERCHANT_ECHO_ID() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__MERCHANT_ECHO_ID }
    method jsget_ORDER_TYPE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__ORDER_TYPE }
    method jsget_MERCHANT_PIN() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__MERCHANT_PIN }
    method jsget_ISP_ECHO_ID() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__ISP_ECHO_ID }
    method jsget_ISP_PIN() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__ISP_PIN }
    method jsget_BILLING_IP_ADDRESS() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_IP_ADDRESS }
    method jsget_MERCHANT_EMAIL() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__MERCHANT_EMAIL }
    method jsget_AUTHORIZATION() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__AUTHORIZATION }
    method jsget_BILLING_PREFIX() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_PREFIX }
    method jsget_BILLING_NAME() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_NAME }
    method jsget_BILLING_FIRST_NAME() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_FIRST_NAME }
    method jsget_BILLING_LAST_NAME() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_LAST_NAME }
    method jsget_BILLING_COMPANY_NAME() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_COMPANY_NAME }
    method jsget_BILLING_ADDRESS1() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_ADDRESS1 }
    method jsget_BILLING_ADDRESS2() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_ADDRESS2 }
    method jsget_BILLING_CITY() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_CITY }
    method jsget_BILLING_STATE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_STATE }
    method jsget_BILLING_ZIP() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_ZIP }
    method jsget_BILLING_COUNTRY() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_COUNTRY }
    method jsget_BILLING_PHONE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_PHONE }
    method jsget_BILLING_FAX() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_FAX }
    method jsget_BILLING_EMAIL() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__BILLING_EMAIL }
    method jsget_CC_NUMBER() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__CC_NUMBER }
    method jsget_CCEXP_MONTH() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__CCEXP_MONTH }
    method jsget_CCEXP_YEAR() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__CCEXP_YEAR }
    method jsget_CNP_RECURRING() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__CNP_RECURRING }
    method jsget_cnp_security() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__cnp_security }
    method jsget_COUNTER() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__COUNTER }
    method jsget_DEBUG() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__DEBUG }
    method jsget_EC_ACCOUNT() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ACCOUNT }
    method jsget_EC_ACCOUNT_TYPE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ACCOUNT_TYPE }
    method jsget_EC_ADDRESS1() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ADDRESS1 }
    method jsget_EC_ADDRESS2() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ADDRESS2 }
    method jsget_EC_BANK_NAME() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_BANK_NAME }
    method jsget_EC_CITY() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_CITY }
    method jsget_EC_EMAIL() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_EMAIL }
    method jsget_EC_FIRST_NAME() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_FIRST_NAME }
    method jsget_EC_ID_COUNTRY() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ID_COUNTRY }
    method jsget_EC_ID_EXP_MM() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ID_EXP_MM }
    method jsget_EC_ID_EXP_DD() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ID_EXP_DD }
    method jsget_EC_ID_EXP_YY() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ID_EXP_YY }
    method jsget_EC_ID_NUMBER() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ID_NUMBER }
    method jsget_EC_ID_STATE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ID_STATE }
    method jsget_EC_ID_TYPE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ID_TYPE }
    method jsget_EC_LAST_NAME() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_LAST_NAME }
    method jsget_EC_BUSINESS_NAME() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_BUSINESS_NAME }
    method jsget_EC_LICENSE_NUMBER() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_LICENSE_NUMBER }
    method jsget_EC_LICENSE_STATE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_LICENSE_STATE }
    method jsget_EC_MERCHANT_REF() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_MERCHANT_REF }
    method jsget_EC_NBDS_CODE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_NBDS_CODE }
    method jsget_EC_OTHER_NAME() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_OTHER_NAME }
    method jsget_EC_PAYEE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_PAYEE }
    method jsget_EC_PAYMENT_TYPE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_PAYMENT_TYPE }
    method jsget_EC_RT() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_RT }
    method jsget_EC_SERIAL_NUMBER() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_SERIAL_NUMBER }
    method jsget_EC_STATE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_STATE }
    method jsget_EC_TRANSACTION_DT() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_TRANSACTION_DT }
    method jsget_EC_ZIP() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__EC_ZIP }
    method jsget_GRAND_TOTAL() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__GRAND_TOTAL }
    method jsget_MERCHANT_TRACE_NBR() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__MERCHANT_TRACE_NBR }
    method jsget_ORDER_NUMBER() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__ORDER_NUMBER }
    method jsget_ORIGINAL_AMOUNT() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__ORIGINAL_AMOUNT }
    method jsget_ORIGINAL_TRANDATE_MM() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__ORIGINAL_TRANDATE_MM }
    method jsget_ORIGINAL_TRANDATE_DD() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__ORIGINAL_TRANDATE_DD }
    method jsget_ORIGINAL_TRANDATE_YYYY() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__ORIGINAL_TRANDATE_YYYY }
    method jsget_ORIGINAL_REFERENCE() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__ORIGINAL_REFERENCE }
    method jsget_PRODUCT_DESCRIPTION() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__PRODUCT_DESCRIPTION }
    method jsget_PURCHASE_ORDER_NUMBER() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__PURCHASE_ORDER_NUMBER }
    method jsget_SALES_TAX() is rw { $jci_EchoPaymentGatewayData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData.jclinit; $jsf_EchoPaymentGatewayData__SALES_TAX }

    method initFields_EchoPaymentGatewayData() {
        self;
    }
    method jinit_EchoPaymentGatewayData_0() {
        self.jinit_Object_0();
        self.initFields_EchoPaymentGatewayData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData', org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::echo::EchoPaymentGatewayData);


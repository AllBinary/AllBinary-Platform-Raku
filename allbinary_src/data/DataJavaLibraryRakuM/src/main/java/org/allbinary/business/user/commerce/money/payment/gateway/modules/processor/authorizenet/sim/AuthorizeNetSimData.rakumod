# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim
use v6.d;
need JR;
need java::lang::Object;
my $jci_AuthorizeNetSimData;
my $jsf_AuthorizeNetSimData__X_FP_HASH = 'x_fp_hash';
my $jsf_AuthorizeNetSimData__X_FP_SEQUENCE = 'x_fp_sequence';
my $jsf_AuthorizeNetSimData__X_FP_TIMESTAMP = 'x_fp_timestamp';
my $jsf_AuthorizeNetSimData__X_SHOW_FORM = 'x_show_form';
my $jsf_AuthorizeNetSimData__X_HEADER_HTML_PAYMENT_FORM = 'x_header_html_payment_form';
my $jsf_AuthorizeNetSimData__X_FOOTER_HTML_PAYMENT_FORM = 'x_footer_html_payment_form';
my $jsf_AuthorizeNetSimData__X_HEADER_HTML_RECEIPT = 'x_header_html_receipt';
my $jsf_AuthorizeNetSimData__X_FOOTER_HTML_RECEIPT = 'x_footer_html_receipt';
my $jsf_AuthorizeNetSimData__X_RECEIPT_LINK_TEXT = 'x_receipt_link_text';
my $jsf_AuthorizeNetSimData__X_RECEIPT_LINK_URL = 'x_receipt_link_url';
my $jsf_AuthorizeNetSimData__X_LOGO_URL = 'x_logo_url';
my $jsf_AuthorizeNetSimData__X_BACKGROUND_URL = 'x_background_url';
my $jsf_AuthorizeNetSimData__X_COLOR_BACKGROUND = 'x_color_background';
my $jsf_AuthorizeNetSimData__X_COLOR_LINK = 'x_color_link';
my $jsf_AuthorizeNetSimData__X_COLOR_TEXT = 'x_color_text';
my $jsf_AuthorizeNetSimData__X_RELAY_URL = 'x_relay_url';

class org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData is java::lang::Object {

    submethod TWEAK() { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; }

    method jclinit() {
        return if $jci_AuthorizeNetSimData;
        $jci_AuthorizeNetSimData = True;
    }
    method jsget_X_FP_HASH() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_FP_HASH }
    method jsget_X_FP_SEQUENCE() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_FP_SEQUENCE }
    method jsget_X_FP_TIMESTAMP() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_FP_TIMESTAMP }
    method jsget_X_SHOW_FORM() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_SHOW_FORM }
    method jsget_X_HEADER_HTML_PAYMENT_FORM() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_HEADER_HTML_PAYMENT_FORM }
    method jsget_X_FOOTER_HTML_PAYMENT_FORM() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_FOOTER_HTML_PAYMENT_FORM }
    method jsget_X_HEADER_HTML_RECEIPT() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_HEADER_HTML_RECEIPT }
    method jsget_X_FOOTER_HTML_RECEIPT() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_FOOTER_HTML_RECEIPT }
    method jsget_X_RECEIPT_LINK_TEXT() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_RECEIPT_LINK_TEXT }
    method jsget_X_RECEIPT_LINK_URL() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_RECEIPT_LINK_URL }
    method jsget_X_LOGO_URL() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_LOGO_URL }
    method jsget_X_BACKGROUND_URL() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_BACKGROUND_URL }
    method jsget_X_COLOR_BACKGROUND() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_COLOR_BACKGROUND }
    method jsget_X_COLOR_LINK() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_COLOR_LINK }
    method jsget_X_COLOR_TEXT() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_COLOR_TEXT }
    method jsget_X_RELAY_URL() is rw { $jci_AuthorizeNetSimData or org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData.jclinit; $jsf_AuthorizeNetSimData__X_RELAY_URL }

    method initFields_AuthorizeNetSimData() {
        self;
    }
    method jinit_AuthorizeNetSimData_0() {
        self.jinit_Object_0();
        self.initFields_AuthorizeNetSimData();
        self;
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData', org::allbinary::business::user::commerce::money::payment::gateway::modules::processor::authorizenet::sim::AuthorizeNetSimData);


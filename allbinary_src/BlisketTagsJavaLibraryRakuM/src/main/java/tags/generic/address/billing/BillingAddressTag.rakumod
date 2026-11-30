# Generated Code Do Not Modify
# package tags.generic.address.billing
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_BillingAddressTag;

class tags::generic::address::billing::BillingAddressTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_BillingAddressTag or tags::generic::address::billing::BillingAddressTag.jclinit; }

    method jclinit() {
        return if $jci_BillingAddressTag;
        $jci_BillingAddressTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_BillingAddressTag() {
        self;
    }
    method jinit_BillingAddressTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_BillingAddressTag();
        self;
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                    self.setName_1('Basic Billing Address View');
                    self.setObjectFile_1('views.generic.address.billing.ValidationView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_EDIT) == 0)) {
                    self.setName_1('Basic Billing Address View');
                    self.setObjectFile_1('views.generic.address.billing.EditValidationView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_NEW) == 0)) {
                    self.setName_1('Basic Billing Address View');
                    self.setObjectFile_1('views.generic.address.billing.NewValidationView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_INSERT) == 0)) {
                    self.setName_1('Basic Billing Address View');
                    self.setObjectFile_1('views.generic.address.billing.AddValidationView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DELETE) == 0)) {
                    self.setName_1('Basic Billing Address View');
                    self.setObjectFile_1('views.generic.address.billing.DeleteValidationView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_SELECT) == 0)) {
                    self.setName_1('Basic Billing Address View');
                    self.setObjectFile_1('views.generic.address.billing.SelectValidationView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::address::BillingAddressData').jsget_SETTOSHIPPINGADDRESS) == 0)) {
                    self.setName_1('Basic Billing Address View');
                    self.setObjectFile_1('views.generic.address.billing.SetValidationView');
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67859 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67859, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN67859;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN67859, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67859;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67859);
                }
            } }
        }
    }
}


JR.register('tags::generic::address::billing::BillingAddressTag', tags::generic::address::billing::BillingAddressTag);


# Generated Code Do Not Modify
# package tags.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_TaxAddressTag;

class tags::generic::address::shipping::TaxAddressTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_TaxAddressTag or tags::generic::address::shipping::TaxAddressTag.jclinit; }

    method jclinit() {
        return if $jci_TaxAddressTag;
        $jci_TaxAddressTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_TaxAddressTag() {
        self;
    }
    method jinit_TaxAddressTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_TaxAddressTag();
        self;
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                    self.setName_1('Basic Shipping Address View');
                    self.setObjectFile_1('views.generic.address.shipping.TaxValidationView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_NEW) == 0)) {
                    self.setName_1('Basic Shipping Address View');
                    self.setObjectFile_1('views.generic.address.shipping.NewValidationView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_INSERT) == 0)) {
                    self.setName_1('Basic Shipping Address View');
                    self.setObjectFile_1('views.generic.address.shipping.AddTaxValidationView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_UPDATE) == 0)) {
                    self.setName_1('Basic Shipping Address View');
                    self.setObjectFile_1('views.generic.address.shipping.UpdateTaxValidationView');
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67445 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67445, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN67445;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN67445, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67445;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67445);
                }
            } }
        }
    }
}


JR.register('tags::generic::address::shipping::TaxAddressTag', tags::generic::address::shipping::TaxAddressTag);


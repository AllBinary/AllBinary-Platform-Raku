# Generated Code Do Not Modify
# package tags.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_ShippingAddressTag;

class tags::generic::address::shipping::ShippingAddressTag is tags::StoreValidationTransformTag {
    has $.jf_value is rw = Any;

    submethod TWEAK() { $jci_ShippingAddressTag or tags::generic::address::shipping::ShippingAddressTag.jclinit; }

    method jclinit() {
        return if $jci_ShippingAddressTag;
        $jci_ShippingAddressTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_ShippingAddressTag() {
        self;
    }
    method jinit_ShippingAddressTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_ShippingAddressTag();
        self;
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                    self.setName_1('Basic Shipping Address View');
                    self.setObjectFile_1('views.generic.address.shipping.ViewShippingAddressesView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_EDIT) == 0)) {
                    self.setName_1('Basic Shipping Address View');
                    self.setObjectFile_1('views.generic.address.shipping.EditShippingAddressesView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_NEW) == 0)) {
                    self.setName_1('Basic Shipping Address View');
                    self.setObjectFile_1('views.generic.address.shipping.NewShippingAddressesView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_INSERT) == 0)) {
                    self.setName_1('Basic Shipping Address View');
                    self.setObjectFile_1('views.generic.address.shipping.AddShippingAddressesView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DELETE) == 0)) {
                    self.setName_1('Basic Shipping Address View');
                    self.setObjectFile_1('views.generic.address.shipping.DeleteShippingAddressesView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_SELECT) == 0)) {
                    self.setName_1('Basic Shipping Address View');
                    self.setObjectFile_1('views.generic.address.shipping.SelectShippingAddressesView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_SETTOBILLINGADDRESS) == 0)) {
                    self.setName_1('Basic Shipping Address View');
                    self.setObjectFile_1('views.generic.address.shipping.SetShippingAddressesView');
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67880 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67880, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN67880;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN67880, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67880;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67880);
                }
            } }
        }
    }
}


JR.register('tags::generic::address::shipping::ShippingAddressTag', tags::generic::address::shipping::ShippingAddressTag);


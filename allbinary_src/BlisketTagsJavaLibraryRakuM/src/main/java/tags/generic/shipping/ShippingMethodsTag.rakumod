# Generated Code Do Not Modify
# package tags.generic.shipping
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_ShippingMethodsTag;

class tags::generic::shipping::ShippingMethodsTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_ShippingMethodsTag or tags::generic::shipping::ShippingMethodsTag.jclinit; }

    method jclinit() {
        return if $jci_ShippingMethodsTag;
        $jci_ShippingMethodsTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_ShippingMethodsTag() {
        self;
    }
    method jinit_ShippingMethodsTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_ShippingMethodsTag();
        self;
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                self.setName_1('Basic Shipping View');
                self.setObjectFile_1('views.generic.shipping.ValidationView');
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67440 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67440, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN67440;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN67440, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67440;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67440);
                }
            } }
        }
    }
}


JR.register('tags::generic::shipping::ShippingMethodsTag', tags::generic::shipping::ShippingMethodsTag);


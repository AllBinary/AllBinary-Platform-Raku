# Generated Code Do Not Modify
# package tags.generic.payment
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_PaymentTag;

class tags::generic::payment::PaymentTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_PaymentTag or tags::generic::payment::PaymentTag.jclinit; }

    method jclinit() {
        return if $jci_PaymentTag;
        $jci_PaymentTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_PaymentTag() {
        self;
    }
    method jinit_PaymentTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_PaymentTag();
        self;
    }
    method doStartTag_0() {
        {
            self.setName_1('Basic Payment View');
            self.setObjectFile_1('views.generic.payment.ValidationView');
            if (((self.getCommand_0()).defined)) {
                if ((((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_VIEW) == 0) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_CHANGE) == 0)) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_ADDNEW) == 0))) {
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_INSERT) == 0)) {
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DELETE) == 0)) {
                    return self.jf_EVAL_BODY_INCLUDE;
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::user::commerce::money::payment::PaymentData').jsget_SELECT) == 0)) {
                    return self.jf_EVAL_BODY_INCLUDE;
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67529 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67529, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN67529;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN67529, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67529;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67529);
                }
            } }
        }
    }
}


JR.register('tags::generic::payment::PaymentTag', tags::generic::payment::PaymentTag);


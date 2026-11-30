# Generated Code Do Not Modify
# package tags.generic.basket
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_MiniBasketTag;

class tags::generic::basket::MiniBasketTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_MiniBasketTag or tags::generic::basket::MiniBasketTag.jclinit; }

    method jclinit() {
        return if $jci_MiniBasketTag;
        $jci_MiniBasketTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_MiniBasketTag() {
        self;
    }
    method jinit_MiniBasketTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_MiniBasketTag();
        self;
    }
    method doStartTag_0() {
        {
            self.setName_1('Mini Basket View');
            self.setObjectFile_1('views.generic.basket.mini.ValidationView');
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67436 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67436, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN67436;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN67436, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67436;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67436);
                }
            } }
        }
    }
}


JR.register('tags::generic::basket::MiniBasketTag', tags::generic::basket::MiniBasketTag);


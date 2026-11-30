# Generated Code Do Not Modify
# package tags.generic.basket
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_BasketTag;

class tags::generic::basket::BasketTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_BasketTag or tags::generic::basket::BasketTag.jclinit; }

    method jclinit() {
        return if $jci_BasketTag;
        $jci_BasketTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_BasketTag() {
        self;
    }
    method jinit_BasketTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_BasketTag();
        self;
    }
    method doStartTag_0() {
        {
            self.setName_1('Basic Basket View');
            self.setObjectFile_1('views.generic.basket.ValidationView');
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67377 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67377, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67377;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67377);
                }
            } }
        }
    }
}


JR.register('tags::generic::basket::BasketTag', tags::generic::basket::BasketTag);


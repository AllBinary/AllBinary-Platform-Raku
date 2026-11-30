# Generated Code Do Not Modify
# package tags.generic.order
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_OrderTag;

class tags::generic::order::OrderTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_OrderTag or tags::generic::order::OrderTag.jclinit; }

    method jclinit() {
        return if $jci_OrderTag;
        $jci_OrderTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_OrderTag() {
        self;
    }
    method jinit_OrderTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_OrderTag();
        self;
    }
    method doStartTag_0() {
        {
            self.setName_1('Basic Order View');
            self.setObjectFile_1('views.generic.order.ValidationView');
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67426 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67426, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67426;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67426);
                }
            } }
        }
    }
}


JR.register('tags::generic::order::OrderTag', tags::generic::order::OrderTag);


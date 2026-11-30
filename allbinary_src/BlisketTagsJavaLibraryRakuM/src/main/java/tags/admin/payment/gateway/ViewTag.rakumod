# Generated Code Do Not Modify
# package tags.admin.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_ViewTag;

class tags::admin::payment::gateway::ViewTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_ViewTag or tags::admin::payment::gateway::ViewTag.jclinit; }

    method jclinit() {
        return if $jci_ViewTag;
        $jci_ViewTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_ViewTag() {
        self;
    }
    method jinit_ViewTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_ViewTag();
        self;
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                    self.setName_1('Validation Gateway View');
                    self.setObjectFile_1('views.admin.payment.gateway.GatewayValidationView');
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67382 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67382, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67382;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67382);
                }
            } }
        }
    }
}


JR.register('tags::admin::payment::gateway::ViewTag', tags::admin::payment::gateway::ViewTag);


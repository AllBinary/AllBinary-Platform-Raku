# Generated Code Do Not Modify
# package tags.admin
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_WorkFlowsTag;

class tags::admin::WorkFlowsTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_WorkFlowsTag or tags::admin::WorkFlowsTag.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowsTag;
        $jci_WorkFlowsTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_WorkFlowsTag() {
        self;
    }
    method jinit_WorkFlowsTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_WorkFlowsTag();
        self;
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_NEW) == 0)) {
                    self.setName_1('New WorkFlow View');
                    self.setObjectFile_1('views.admin.workflow.NewView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_INSERT) == 0)) {
                    self.setName_1('Add Validation WorkFlow View');
                    self.setObjectFile_1('views.admin.workflow.AddValidationView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                    self.setName_1('Validation WorkFlow View');
                    self.setObjectFile_1('views.admin.workflow.WorkflowsValidationView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_EDIT) == 0)) {
                    self.setName_1('Validation WorkFlow View');
                    self.setObjectFile_1('views.admin.workflow.EditValidationView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_UPDATE) == 0)) {
                    self.setName_1('Update Validation WorkFlow View');
                    self.setObjectFile_1('views.admin.workflow.UpdateValidationView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DELETE) == 0)) {
                    self.setName_1('Delete Validation WorkFlow View');
                    self.setObjectFile_1('views.admin.workflow.DeleteValidationView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_BACKUP) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_RESTORE) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DROP) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_CREATE) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('View not implemented'));
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67372 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67372, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67372;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67372);
                }
            } }
        }
    }
}


JR.register('tags::admin::WorkFlowsTag', tags::admin::WorkFlowsTag);


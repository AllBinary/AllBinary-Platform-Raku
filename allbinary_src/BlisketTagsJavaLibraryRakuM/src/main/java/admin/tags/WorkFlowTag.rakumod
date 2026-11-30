# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_WorkFlowTag;

class admin::tags::WorkFlowTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_WorkFlowTag or admin::tags::WorkFlowTag.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowTag;
        $jci_WorkFlowTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_WorkFlowTag() {
        self;
    }
    method jinit_WorkFlowTag_0() {
        self.jinit_TableTag_0();
        self.initFields_WorkFlowTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::WorkFlowHelperFactory').new.jinit_WorkFlowHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::WorkFlowHelperFactory').new.jinit_WorkFlowHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::WorkFlowTag', admin::tags::WorkFlowTag);


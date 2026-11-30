# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_InitTag;

class admin::tags::InitTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_InitTag or admin::tags::InitTag.jclinit; }

    method jclinit() {
        return if $jci_InitTag;
        $jci_InitTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_InitTag() {
        self;
    }
    method jinit_InitTag_0() {
        self.jinit_TableTag_0();
        self.initFields_InitTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::InitHelperFactory').new.jinit_InitHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::InitHelperFactory').new.jinit_InitHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::InitTag', admin::tags::InitTag);


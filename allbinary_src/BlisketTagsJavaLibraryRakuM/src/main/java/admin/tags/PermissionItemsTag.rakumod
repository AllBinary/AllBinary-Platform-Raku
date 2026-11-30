# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_PermissionItemsTag;

class admin::tags::PermissionItemsTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_PermissionItemsTag or admin::tags::PermissionItemsTag.jclinit; }

    method jclinit() {
        return if $jci_PermissionItemsTag;
        $jci_PermissionItemsTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_PermissionItemsTag() {
        self;
    }
    method jinit_PermissionItemsTag_0() {
        self.jinit_TableTag_0();
        self.initFields_PermissionItemsTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::PermissionItemsHelperFactory').new.jinit_PermissionItemsHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::PermissionItemsRequestHelperFactory').new.jinit_PermissionItemsRequestHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::PermissionItemsTag', admin::tags::PermissionItemsTag);


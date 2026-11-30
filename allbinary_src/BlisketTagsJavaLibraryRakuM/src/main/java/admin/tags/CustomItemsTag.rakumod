# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_CustomItemsTag;

class admin::tags::CustomItemsTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_CustomItemsTag or admin::tags::CustomItemsTag.jclinit; }

    method jclinit() {
        return if $jci_CustomItemsTag;
        $jci_CustomItemsTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_CustomItemsTag() {
        self;
    }
    method jinit_CustomItemsTag_0() {
        self.jinit_TableTag_0();
        self.initFields_CustomItemsTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::CustomItemsHelperFactory').new.jinit_CustomItemsHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::CustomItemsRequestHelperFactory').new.jinit_CustomItemsRequestHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::CustomItemsTag', admin::tags::CustomItemsTag);


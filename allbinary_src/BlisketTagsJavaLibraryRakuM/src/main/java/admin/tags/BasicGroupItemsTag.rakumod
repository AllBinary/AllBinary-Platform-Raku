# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_BasicGroupItemsTag;

class admin::tags::BasicGroupItemsTag is admin::tags::TableTag {
    has $.jf_propertiesHashMap is rw = Any;

    submethod TWEAK() { $jci_BasicGroupItemsTag or admin::tags::BasicGroupItemsTag.jclinit; }

    method jclinit() {
        return if $jci_BasicGroupItemsTag;
        $jci_BasicGroupItemsTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_BasicGroupItemsTag() {
        self;
    }
    method jinit_BasicGroupItemsTag_0() {
        self.jinit_TableTag_0();
        self.initFields_BasicGroupItemsTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::BasicGroupItemsHelperFactory').new.jinit_BasicGroupItemsHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::BasicGroupItemsRequestHelperFactory').new.jinit_BasicGroupItemsRequestHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::BasicGroupItemsTag', admin::tags::BasicGroupItemsTag);


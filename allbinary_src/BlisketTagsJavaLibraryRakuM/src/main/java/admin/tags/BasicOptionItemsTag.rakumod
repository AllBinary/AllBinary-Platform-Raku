# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_BasicOptionItemsTag;

class admin::tags::BasicOptionItemsTag is admin::tags::TableTag {
    has $.jf_propertiesHashMap is rw = Any;

    submethod TWEAK() { $jci_BasicOptionItemsTag or admin::tags::BasicOptionItemsTag.jclinit; }

    method jclinit() {
        return if $jci_BasicOptionItemsTag;
        $jci_BasicOptionItemsTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_BasicOptionItemsTag() {
        self;
    }
    method jinit_BasicOptionItemsTag_0() {
        self.jinit_TableTag_0();
        self.initFields_BasicOptionItemsTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::BasicOptionItemsHelperFactory').new.jinit_BasicOptionItemsHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::BasicOptionItemsRequestHelperFactory').new.jinit_BasicOptionItemsRequestHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::BasicOptionItemsTag', admin::tags::BasicOptionItemsTag);


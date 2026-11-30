# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_SpecialItemsTag;

class admin::tags::SpecialItemsTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_SpecialItemsTag or admin::tags::SpecialItemsTag.jclinit; }

    method jclinit() {
        return if $jci_SpecialItemsTag;
        $jci_SpecialItemsTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_SpecialItemsTag() {
        self;
    }
    method jinit_SpecialItemsTag_0() {
        self.jinit_TableTag_0();
        self.initFields_SpecialItemsTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::SpecialItemsHelperFactory').new.jinit_SpecialItemsHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::SpecialItemsRequestHelperFactory').new.jinit_SpecialItemsRequestHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::SpecialItemsTag', admin::tags::SpecialItemsTag);


# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_XmlOptionItemsTag;

class admin::tags::XmlOptionItemsTag is admin::tags::TableTag {

    submethod TWEAK() { $jci_XmlOptionItemsTag or admin::tags::XmlOptionItemsTag.jclinit; }

    method jclinit() {
        return if $jci_XmlOptionItemsTag;
        $jci_XmlOptionItemsTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_XmlOptionItemsTag() {
        self;
    }
    method jinit_XmlOptionItemsTag_0() {
        self.jinit_TableTag_0();
        self.initFields_XmlOptionItemsTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::XmlOptionItemsHelperFactory').new.jinit_XmlOptionItemsHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::XmlOptionItemsRequestHelperFactory').new.jinit_XmlOptionItemsRequestHelperFactory_0());
        self;
    }
}


JR.register('admin::tags::XmlOptionItemsTag', admin::tags::XmlOptionItemsTag);


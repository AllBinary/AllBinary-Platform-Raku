# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_InventoryTag;

class admin::tags::InventoryTag is admin::tags::TableTag {
    has $.jf_storeName is rw = Any;

    submethod TWEAK() { $jci_InventoryTag or admin::tags::InventoryTag.jclinit; }

    method jclinit() {
        return if $jci_InventoryTag;
        $jci_InventoryTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_InventoryTag() {
        self;
    }
    method jinit_InventoryTag_0() {
        self.jinit_TableTag_0();
        self.initFields_InventoryTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::InventoryHelperFactory').new.jinit_InventoryHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::InventoryRequestHelperFactory').new.jinit_InventoryRequestHelperFactory_0());
        self;
    }
    method setStoreName_1($value is copy) {
        $!jf_storeName = $value;
    }
    method doStartTag_0() {
        {
            if (self.isEnabled_0()) {
                if (((self.getCommand_0()).defined)) {
                    if (((((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_BACKUP) != 0) && (self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_RESTORE) != 0)) && (self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_CREATE) != 0)) && (self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DROP) != 0))) {
                        my $parentTag = self.getParent_0();
                        JR.c('admin::tags::ParentInventoryTagHelper').getInstance_0().isValid_2(self, $parentTag);
                        self.getPropertiesHashMap_0().put_2(JR.c('admin::tags::AbTagData').jsget_PARENT, $parentTag);
                        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
                    }
                    return self.admin::tags::TableTag::doStartTag_0();
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN68680 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68680, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68680;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN68680);
                }
            } }
        }
    }
}


JR.register('admin::tags::InventoryTag', admin::tags::InventoryTag);


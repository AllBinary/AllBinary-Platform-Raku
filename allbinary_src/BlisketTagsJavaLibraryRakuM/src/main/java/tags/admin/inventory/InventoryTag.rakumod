# Generated Code Do Not Modify
# package tags.admin.inventory
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_InventoryTag;

class tags::admin::inventory::InventoryTag is tags::StoreValidationTransformTag {

    submethod TWEAK() { $jci_InventoryTag or tags::admin::inventory::InventoryTag.jclinit; }

    method jclinit() {
        return if $jci_InventoryTag;
        $jci_InventoryTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_InventoryTag() {
        self;
    }
    method jinit_InventoryTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_InventoryTag();
        self;
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_INSERT) == 0)) {
                    self.setName_1('Add Inventory Item Validation View');
                    self.setObjectFile_1('views.admin.inventory.AddFileValidationView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DELETE) == 0)) {
                    self.setName_1('Delete Inventory Item Validation View');
                    self.setObjectFile_1('views.admin.inventory.DeleteFileValidationView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_EDIT) == 0)) {
                    self.setName_1('Edit Inventory Item Validation View');
                    self.setObjectFile_1('views.admin.inventory.EditValidationView');
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_NEW) == 0)) {
                    self.setName_1('New Inventory Item Validation View');
                    self.setObjectFile_1('views.admin.inventory.NewValidationView');
                } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_UPDATE) == 0)) {
                    self.setName_1('Update Inventory Item Validation View');
                    self.setObjectFile_1('views.admin.inventory.UpdateFileValidationView');
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
                return self.tags::StoreValidationTransformTag::doStartTag_0();
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN67719 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67719, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN67719;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN67719, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67719;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN67719);
                }
            } }
        }
    }
}


JR.register('tags::admin::inventory::InventoryTag', tags::admin::inventory::InventoryTag);


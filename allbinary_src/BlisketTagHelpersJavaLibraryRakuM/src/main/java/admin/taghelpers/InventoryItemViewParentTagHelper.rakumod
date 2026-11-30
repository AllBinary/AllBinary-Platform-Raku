# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_InventoryItemViewParentTagHelper;
my $jsf_InventoryItemViewParentTagHelper__instance = Any;

class admin::taghelpers::InventoryItemViewParentTagHelper is java::lang::Object {

    submethod TWEAK() { $jci_InventoryItemViewParentTagHelper or admin::taghelpers::InventoryItemViewParentTagHelper.jclinit; }

    method jclinit() {
        return if $jci_InventoryItemViewParentTagHelper;
        $jci_InventoryItemViewParentTagHelper = True;
        $jsf_InventoryItemViewParentTagHelper__instance = JR.c('admin::taghelpers::InventoryItemViewParentTagHelper').new.jinit_InventoryItemViewParentTagHelper_0();
    }
    method jsget_instance() is rw { $jci_InventoryItemViewParentTagHelper or admin::taghelpers::InventoryItemViewParentTagHelper.jclinit; $jsf_InventoryItemViewParentTagHelper__instance }

    method initFields_InventoryItemViewParentTagHelper() {
        self;
    }

    method jinit_InventoryItemViewParentTagHelper_0() {
        self.jinit_Object_0();
        self.initFields_InventoryItemViewParentTagHelper();
        self;
    }
    method getInstance_0() {
        $jci_InventoryItemViewParentTagHelper or admin::taghelpers::InventoryItemViewParentTagHelper.jclinit;
        return $jsf_InventoryItemViewParentTagHelper__instance;
    }
    method getInventoryItemView_1($inventoryTag is copy) {
        if ((($inventoryTag).defined)) {
            self.checkForValidationViewHelper_1($inventoryTag.getHelper_0());
            my $validationViewHelper = $inventoryTag.getHelper_0();
            my $viewObject = $validationViewHelper.getViewObject_0();
            if (($viewObject.getTypeId_0() != JR.c('views::admin::inventory::InventoryItemView').jsget_TYPE_ID)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Must have ');
                $stringBuffer.append_1('InventoryItemView and not: ');
                $stringBuffer.append_1(JR.getClass($inventoryTag.getHelper_0()).getName_0());
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($stringBuffer.toString_0()));
            }
            return $viewObject;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Must have parent tag.'));
        }
    }
    method getDownloadableInventoryItemView_1($inventoryTag is copy) {
        if ((($inventoryTag).defined)) {
            self.checkForValidationViewHelper_1($inventoryTag.getHelper_0());
            my $validationViewHelper = $inventoryTag.getHelper_0();
            my $viewObject = $validationViewHelper.getViewObject_0();
            if (($viewObject.getTypeId_0() != JR.c('views::admin::inventory::download::DownloadableInventoryItemView').jsget_TYPE_ID)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Must have ');
                $stringBuffer.append_1('DownloadableInventoryItemView and not: ');
                $stringBuffer.append_1(JR.getClass($inventoryTag.getHelper_0()).getName_0());
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($stringBuffer.toString_0()));
            }
            return $viewObject;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Must have parent tag.'));
        }
    }
    method getRequestMapInterface_1($inventoryTag is copy) {
        if ((($inventoryTag).defined)) {
            self.checkForValidationViewHelper_1($inventoryTag.getHelper_0());
            my $validationViewHelper = $inventoryTag.getHelper_0();
            my $viewObject = $validationViewHelper.getViewObject_0();
            if ((($viewObject.getTypeId_0() != JR.c('views::admin::inventory::InventoryItemView').jsget_TYPE_ID) && ($viewObject.getTypeId_0() != JR.c('views::admin::inventory::download::DownloadableInventoryItemView').jsget_TYPE_ID))) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Must have ');
                $stringBuffer.append_1('specific TYPE_ID and not: ');
                $stringBuffer.append_1(JR.getClass($inventoryTag.getHelper_0()).getName_0());
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($stringBuffer.toString_0()));
            }
            return $viewObject;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Must have parent tag.'));
        }
    }
    method checkForValidationViewHelper_1($helperObject is copy) {
        if ((!(JR.instanceOf($helperObject, JR.c('taghelpers::ValidationViewHelper'))))) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Must have ');
            $stringBuffer.append_1('ValidationViewHelper');
            $stringBuffer.append_1('and not: ');
            $stringBuffer.append_1(JR.getClass($helperObject).getName_0());
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($stringBuffer.toString_0()));
        }
    }
}


JR.register('admin::taghelpers::InventoryItemViewParentTagHelper', admin::taghelpers::InventoryItemViewParentTagHelper);


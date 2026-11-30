# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::CategoryView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_StoreThemeCategoryView;

class org::allbinary::business::category::store::theme::StoreThemeCategoryView is org::allbinary::business::category::CategoryView does org::allbinary::data::tree::dom::DomNodeInterface {

    submethod TWEAK() { $jci_StoreThemeCategoryView or org::allbinary::business::category::store::theme::StoreThemeCategoryView.jclinit; }

    method jclinit() {
        return if $jci_StoreThemeCategoryView;
        $jci_StoreThemeCategoryView = True;
        org::allbinary::business::category::CategoryView.jclinit;
    }

    method initFields_StoreThemeCategoryView() {
        self;
    }
    method jinit_StoreThemeCategoryView_1($categoryInterface is copy) {
        self.jinit_CategoryView_1($categoryInterface);
        self.initFields_StoreThemeCategoryView();
        self;
    }
    method toXmlNode_1($document is copy) {
        my $node = self.org::allbinary::business::category::CategoryView::toXmlNode_1($document);
        my $storeThemeCategoryInterface = self.getCategoryInterface_0();
        my $themeValidationArray = $storeThemeCategoryInterface.getThemes_0().toArray_0();
        JR.c('java::util::Arrays').sort_2($themeValidationArray, JR.c('org::allbinary::business::category::store::theme::ThemeComparator').new.jinit_ThemeComparator_0());
        my $size = $themeValidationArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $themeValidation = $themeValidationArray[$index];
            $node.appendChild_1($themeValidation.toXmlNode_1($document));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::business::category::store::theme::StoreThemeCategoryView', org::allbinary::business::category::store::theme::StoreThemeCategoryView);


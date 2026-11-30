# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::CategoryView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_StoreThemeCategoryPathView;

class org::allbinary::business::category::store::theme::StoreThemeCategoryPathView is org::allbinary::business::category::CategoryView does org::allbinary::data::tree::dom::DomNodeInterface {

    submethod TWEAK() { $jci_StoreThemeCategoryPathView or org::allbinary::business::category::store::theme::StoreThemeCategoryPathView.jclinit; }

    method jclinit() {
        return if $jci_StoreThemeCategoryPathView;
        $jci_StoreThemeCategoryPathView = True;
        org::allbinary::business::category::CategoryView.jclinit;
    }

    method initFields_StoreThemeCategoryPathView() {
        self;
    }
    method jinit_StoreThemeCategoryPathView_1($categoryInterface is copy) {
        self.jinit_CategoryView_1($categoryInterface);
        self.initFields_StoreThemeCategoryPathView();
        self;
    }
    method toXmlNode_1($document is copy) {
        my $node = self.org::allbinary::business::category::CategoryView::toXmlNode_1($document);
        my $storeThemeCategoryInterface = self.getCategoryInterface_0();
        my $themeArray = $storeThemeCategoryInterface.getThemes_0().toArray_0();
        my $size = $themeArray.elems;
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $themeValidation = $themeArray[$i];
            my $domNodeInterface = JR.c('org::allbinary::logic::visual::theme::ThemePropertiesView').new.jinit_ThemePropertiesView_1($themeValidation);
            $node.appendChild_1($domNodeInterface.toXmlNode_1($document));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::business::category::store::theme::StoreThemeCategoryPathView', org::allbinary::business::category::store::theme::StoreThemeCategoryPathView);


# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::Category;
need org::allbinary::business::category::store::theme::StoreThemeCategoryInterface;
my $jci_StoreThemeCategory;

class org::allbinary::business::category::store::theme::StoreThemeCategory is org::allbinary::business::category::Category does org::allbinary::business::category::store::theme::StoreThemeCategoryInterface {
    has $.jf_transformInfoInterface is rw = Any;
    has $.jf_themeVector is rw = Any;

    submethod TWEAK() { $jci_StoreThemeCategory or org::allbinary::business::category::store::theme::StoreThemeCategory.jclinit; }

    method jclinit() {
        return if $jci_StoreThemeCategory;
        $jci_StoreThemeCategory = True;
        org::allbinary::business::category::Category.jclinit;
    }

    method initFields_StoreThemeCategory() {
        self;
    }
    method jinit_StoreThemeCategory_3($transformInfoInterface is copy, $categoryPropertiesFactoryInterface is copy, $level is copy) {
        self.jinit_Category_2($categoryPropertiesFactoryInterface, $level);
        self.initFields_StoreThemeCategory();
        $!jf_transformInfoInterface = $transformInfoInterface;
        $!jf_themeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    multi method jinit_StoreThemeCategory_4($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $rootCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $parentCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $categoryPropertiesFactoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface')) }) {
        self.jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        self.initFields_StoreThemeCategory();
        $!jf_transformInfoInterface = $transformInfoInterface;
        $!jf_themeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    multi method jinit_StoreThemeCategory_4($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }, $categoryPropertiesFactoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface')) }, Int $level is copy) {
        self.jinit_Category_2($categoryPropertiesFactoryInterface, $level);
        self.initFields_StoreThemeCategory();
        $!jf_transformInfoInterface = $transformInfoInterface;
        $!jf_themeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self.addThemes_1($node);
        self;
    }
    method jinit_StoreThemeCategory_5($transformInfoInterface is copy, $node is copy, $rootCategoryInterface is copy, $parentCategoryInterface is copy, $categoryPropertiesFactoryInterface is copy) {
        self.jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        self.initFields_StoreThemeCategory();
        $!jf_transformInfoInterface = $transformInfoInterface;
        $!jf_themeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self.addThemes_1($node);
        self;
    }
    method getTransformInfoInterface_0() {
        return $!jf_transformInfoInterface;
    }
    method addThemes_1($node is copy) {
        my $themesNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::logic::visual::theme::ThemesData').getInstance_0().jf_NAME, $node.getChildNodes_0());
        my $nodeList = $themesNode.getChildNodes_0();
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $themeNode = $nodeList.item_1($index);
            if (($themeNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::logic::visual::theme::ThemeData').getInstance_0().jf_NAME) == 0)) {
                $!jf_themeVector.add_1(JR.c('org::allbinary::logic::visual::theme::ThemeValidation').new.jinit_ThemeValidation_2(self, $themeNode));
            }
        }
        }
    }
    method addTheme_1($themeValidation is copy) {
        $!jf_themeVector.add_1($themeValidation);
    }
    method getThemes_0() {
        return $!jf_themeVector;
    }
    method isValid_0() {
        if ((!self.org::allbinary::business::category::Category::isValid_0().booleanValue_0())) {
            return False;
        }
        return True;
    }
    method toHashMap_0() {
        my $categoryHashMap = self.org::allbinary::business::category::Category::toHashMap_0();
        $categoryHashMap.put_2(JR.c('org::allbinary::logic::visual::theme::ThemesData').getInstance_0().jf_NAME, $!jf_themeVector);
        return $categoryHashMap;
    }
    method toVector_0() {
        my $categoryVector = self.org::allbinary::business::category::Category::toVector_0();
        return $categoryVector;
    }
}


JR.register('org::allbinary::business::category::store::theme::StoreThemeCategory', org::allbinary::business::category::store::theme::StoreThemeCategory);


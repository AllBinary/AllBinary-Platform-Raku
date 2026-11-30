# Generated Code Do Not Modify
# package org.allbinary.business.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_CategoriesView;

class org::allbinary::business::category::CategoriesView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_categoryInterface is rw = Any;

    submethod TWEAK() { $jci_CategoriesView or org::allbinary::business::category::CategoriesView.jclinit; }

    method jclinit() {
        return if $jci_CategoriesView;
        $jci_CategoriesView = True;
    }

    method initFields_CategoriesView() {
        self;
    }
    method jinit_CategoriesView_1($categoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_CategoriesView();
        $!jf_categoryInterface = $categoryInterface;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $node = JR.c('org::allbinary::business::category::CategoryView').new.jinit_CategoryView_1($!jf_categoryInterface).toXmlNode_1($document);
        my $childArray = $!jf_categoryInterface.getChildNodes_0().toArray_0();
        my $size = $childArray.elems;
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $childCategoryInterface = $childArray[$i];
            my $childCategoryNode = JR.c('org::allbinary::business::category::CategoriesView').new.jinit_CategoriesView_1($childCategoryInterface).toXmlNode_1($document);
            $node.appendChild_1($childCategoryNode);
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::business::category::CategoriesView', org::allbinary::business::category::CategoriesView);


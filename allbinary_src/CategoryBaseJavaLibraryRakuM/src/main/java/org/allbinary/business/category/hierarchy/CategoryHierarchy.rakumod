# Generated Code Do Not Modify
# package org.allbinary.business.category.hierarchy
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::hierarchy::CategoryHierarchyInterface;
my $jci_CategoryHierarchy;

class org::allbinary::business::category::hierarchy::CategoryHierarchy is java::lang::Object does org::allbinary::business::category::hierarchy::CategoryHierarchyInterface {
    has $.jf_rootCategoryInterface is rw = Any;
    has $.jf_parentCategoryInterface is rw = Any;
    has $.jf_level is rw = 0;

    submethod TWEAK() { $jci_CategoryHierarchy or org::allbinary::business::category::hierarchy::CategoryHierarchy.jclinit; }

    method jclinit() {
        return if $jci_CategoryHierarchy;
        $jci_CategoryHierarchy = True;
    }

    method initFields_CategoryHierarchy() {
        self;
    }
    method jinit_CategoryHierarchy_2($rootCategoryInterface is copy, $parentCategoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_CategoryHierarchy();
        $!jf_level = 0;
        self.setRoot_1($rootCategoryInterface);
        self.setParent_1($parentCategoryInterface);
        self;
    }
    multi method jinit_CategoryHierarchy_3($rootCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $parentCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, Int $level is copy) {
        self.jinit_Object_0();
        self.initFields_CategoryHierarchy();
        $!jf_level = $level;
        self.setRoot_1($rootCategoryInterface);
        self.setParent_1($parentCategoryInterface);
        self;
    }
    multi method jinit_CategoryHierarchy_3($rootCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $parentCategoryInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::CategoryInterface')) }, $categoryPropertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_CategoryHierarchy();
        my $levelString = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getNonNull_1($categoryPropertiesHashMap.get_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_LEVEL));
        $!jf_level = JR.c('java::lang::Integer').valueOf_1($levelString).intValue_0();
        self.setRoot_1($rootCategoryInterface);
        self.setParent_1($parentCategoryInterface);
        self;
    }
    method getLevel_0() {
        return $!jf_level;
    }
    method getLevelString_0() {
        return JR.c('java::lang::Integer').toString_1($!jf_level);
    }
    method setLevel_1($level is copy) {
        $!jf_level = $level;
    }
    method setParent_1($categoryInterface is copy) {
        $!jf_parentCategoryInterface = $categoryInterface;
    }
    method setRoot_1($categoryInterface is copy) {
        $!jf_rootCategoryInterface = $categoryInterface;
    }
    method getRoot_0() {
        return $!jf_rootCategoryInterface;
    }
    method getParent_0() {
        return $!jf_parentCategoryInterface;
    }
}


JR.register('org::allbinary::business::category::hierarchy::CategoryHierarchy', org::allbinary::business::category::hierarchy::CategoryHierarchy);


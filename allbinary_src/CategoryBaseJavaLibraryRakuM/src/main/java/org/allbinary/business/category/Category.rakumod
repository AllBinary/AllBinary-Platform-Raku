# Generated Code Do Not Modify
# package org.allbinary.business.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::CategoryInterface;
my $jci_Category;
my $jsf_Category__NOT_ROOT = 'This is not the root so it has no file path.';

class org::allbinary::business::category::Category is java::lang::Object does org::allbinary::business::category::CategoryInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_categoryHierarchyInterface is rw = Any;
    has $.jf_categoryPropertiesInterface is rw = Any;
    has $.jf_childCategoryVector is rw = Any;
    has $.jf_typeVector is rw = Any;
    has $.jf_PROPERTIES is rw = Any;
    has $.jf_CATEGORY is rw = Any;

    submethod TWEAK() { $jci_Category or org::allbinary::business::category::Category.jclinit; }

    method jclinit() {
        return if $jci_Category;
        $jci_Category = True;
    }
    method jsget_NOT_ROOT() is rw { $jci_Category or org::allbinary::business::category::Category.jclinit; $jsf_Category__NOT_ROOT }

    method initFields_Category() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_childCategoryVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_typeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_PROPERTIES = 1;
        $!jf_CATEGORY = 0;
        self;
    }
    method jinit_Category_1($categoryPropertiesFactoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_Category();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_CONSTRUCTOR, self, 'Category(CategoryPropertiesFactoryInterface)');
        }
        $!jf_categoryPropertiesInterface = $categoryPropertiesFactoryInterface.getInstance_0();
        $!jf_categoryHierarchyInterface = JR.c('org::allbinary::business::category::hierarchy::CategoryHierarchy').new.jinit_CategoryHierarchy_2(self, self);
        self.log_0();
        self;
    }
    method jinit_Category_2($categoryPropertiesFactoryInterface is copy, $level is copy) {
        self.jinit_Object_0();
        self.initFields_Category();
        $!jf_categoryPropertiesInterface = $categoryPropertiesFactoryInterface.getInstance_0();
        $!jf_categoryHierarchyInterface = JR.c('org::allbinary::business::category::hierarchy::CategoryHierarchy').new.jinit_CategoryHierarchy_3(self, self, $level);
        self.log_0();
        self;
    }
    method jinit_Category_3($rootCategoryInterface is copy, $parentCategoryInterface is copy, $categoryPropertiesFactoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_Category();
        $!jf_categoryPropertiesInterface = $categoryPropertiesFactoryInterface.getInstance_0();
        $!jf_categoryHierarchyInterface = JR.c('org::allbinary::business::category::hierarchy::CategoryHierarchy').new.jinit_CategoryHierarchy_2($rootCategoryInterface, $parentCategoryInterface);
        self.log_0();
        self;
    }
    method getKey_0() {
        return $!jf_categoryPropertiesInterface.getKey_0();
    }
    method getRootFilePath_0() {
        my $rootAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($jsf_Category__NOT_ROOT, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        my $categoryInterface = $!jf_categoryHierarchyInterface.getRoot_0();
        if ($categoryInterface.getProperties_0().isRoot_0()) {
            my $rootCategoryPropertiesInterface = $categoryInterface.getProperties_0();
            $rootAbPath = $rootCategoryPropertiesInterface.getRootFilePath_0();
        }
        return $rootAbPath;
    }
    method getFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(self.getRootFilePath_0().toString_0()) ~ JR.s(self.getProperties_0().getPath_1(self.getHierarchy_0()).toString_0())), self.getProperties_0().getFileName_0());
    }
    method getWebAppPath_0() {
        my $categoryInterface = $!jf_categoryHierarchyInterface.getRoot_0();
        return $categoryInterface.getProperties_0().getWebAppPath_0();
    }
    method getPath_0() {
        return $!jf_categoryPropertiesInterface.getPath_1($!jf_categoryHierarchyInterface);
    }
    method addChildProperty_1($categoryPropertiesInterface is copy) {
        $!jf_typeVector.add_1($!jf_PROPERTIES);
        return $!jf_childCategoryVector.add_1($categoryPropertiesInterface);
    }
    method addChild_1($categoryInterface is copy) {
        self.removeDuplicateChild_1($categoryInterface);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $!jf_logUtil.putF_3('adding', self, 'addChild');
        }
        my $childCategoryHierarchyInterface = $categoryInterface.getHierarchy_0();
        $childCategoryHierarchyInterface.setParent_1(self);
        $childCategoryHierarchyInterface.setRoot_1(self.getHierarchy_0().getRoot_0());
        $categoryInterface.setHierarchy_1($childCategoryHierarchyInterface);
        $!jf_typeVector.add_1($!jf_CATEGORY);
        return $!jf_childCategoryVector.add_1($categoryInterface);
    }
    method getChildNodes_0() {
        return $!jf_childCategoryVector;
    }
    method removeChild_1($categoryInterface is copy) {
        my $removalVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $bool_return = False;
        my $size = $!jf_childCategoryVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if ((JR.same($!jf_CATEGORY, $!jf_typeVector.get_1($index)))) {
                my $anyType = $!jf_childCategoryVector.get_1($index);
                my $currentCategoryInterface = $anyType;
                if (($currentCategoryInterface.getProperties_0().getValue_0().compareTo_1($categoryInterface.getProperties_0().getValue_0()) == 0)) {
                    $removalVector.add_1($currentCategoryInterface);
                    $bool_return = True;
                }
            }
        }
        }
        self.removal_1($removalVector);
        return $bool_return;
    }
    method removal_1($removalVector is copy) {
        my $removalSize = $removalVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $removalSize); JR.inc('INT', $index, 1)) {
            my $anyType = $removalVector.get_1($index);
            my $objectIndex = $!jf_childCategoryVector.indexOf_1($anyType);
            $!jf_typeVector.remove_1($objectIndex);
            $!jf_childCategoryVector.remove_1($objectIndex);
        }
        }
    }
    method removeDuplicateChild_1($categoryInterface is copy) {
        my $removalVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $bool_return = False;
        my $size = $!jf_childCategoryVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $anyType = $!jf_childCategoryVector.get_1($index);
            if ((JR.same($!jf_PROPERTIES, $!jf_typeVector.get_1($index)))) {
                my $categoryPropertiesInterface = $anyType;
                if (($categoryInterface.getProperties_0().getValue_0().compareTo_1($categoryPropertiesInterface.getValue_0()) == 0)) {
                    $removalVector.add_1($categoryPropertiesInterface);
                    $bool_return = True;
                    last;
                }
            } elsif ((JR.same($!jf_CATEGORY, $!jf_typeVector.get_1($index)))) {
                my $existingCategoryInterface = $anyType;
                my $categoryPropertiesInterface = $existingCategoryInterface.getProperties_0();
                if (($categoryInterface.getProperties_0().getValue_0().compareTo_1($categoryPropertiesInterface.getValue_0()) == 0)) {
                    $removalVector.add_1($existingCategoryInterface);
                    $bool_return = True;
                    last;
                }
            }
        }
        }
        self.removal_1($removalVector);
        return $bool_return;
    }
    method isLeaf_0() {
        if ((!($!jf_childCategoryVector).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Category Error'));
        }
        if (($!jf_childCategoryVector.size_0() == 0)) {
            return True;
        } else {
            return False;
        }
    }
    method getProperties_0() {
        return $!jf_categoryPropertiesInterface;
    }
    method setProperties_1($categoryPropertiesInterface is copy) {
        $!jf_categoryPropertiesInterface = $categoryPropertiesInterface;
    }
    method getHierarchy_0() {
        return $!jf_categoryHierarchyInterface;
    }
    method setHierarchy_1($categoryHierarchyInterface is copy) {
        $!jf_categoryHierarchyInterface = $categoryHierarchyInterface;
    }
    method isValid_0() {
        if ((!$!jf_categoryPropertiesInterface.isValid_0().booleanValue_0())) {
            return False;
        }
        my $size = $!jf_childCategoryVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $anyType = $!jf_childCategoryVector.get_1($index);
            if ((JR.same($!jf_PROPERTIES, $!jf_typeVector.get_1($index)))) {
                my $categoryPropertiesInterface = $anyType;
                if ((!$categoryPropertiesInterface.isValid_0().booleanValue_0())) {
                    return False;
                }
            } elsif ((JR.same($!jf_CATEGORY, $!jf_typeVector.get_1($index)))) {
                my $categoryInterface = $anyType;
                if ((!$categoryInterface.isValid_0().booleanValue_0())) {
                    return False;
                }
            }
        }
        }
        return True;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method validationInfo_0() {
        return Any;
    }
    method toHashMap_0() {
        my $categoryHashMap = $!jf_categoryPropertiesInterface.toHashMap_0();
        return $categoryHashMap;
    }
    method toVector_0() {
        my $categoryVector = $!jf_categoryPropertiesInterface.toVector_0();
        $categoryVector.add_1($!jf_childCategoryVector);
        return $categoryVector;
    }
    method log_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Category Name: ');
            $stringBuffer.append_1($!jf_categoryPropertiesInterface.getValue_0());
            $stringBuffer.append_1("\nPath = ");
            $stringBuffer.append_1(self.getPath_0().toString_0());
            $stringBuffer.append_1("\nFile Path: ");
            $stringBuffer.append_1(self.getFilePath_0().toString_0());
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'log()');
        }
    }
}


JR.register('org::allbinary::business::category::Category', org::allbinary::business::category::Category);


# Generated Code Do Not Modify
# package org.allbinary.business.category.properties
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::properties::CategoryPropertiesInterface;
my $jci_CategoryProperties;
my $jsf_CategoryProperties__MAXDEPTH = 100;

class org::allbinary::business::category::properties::CategoryProperties is java::lang::Object does org::allbinary::business::category::properties::CategoryPropertiesInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_category is rw = Any;

    submethod TWEAK() { $jci_CategoryProperties or org::allbinary::business::category::properties::CategoryProperties.jclinit; }

    method jclinit() {
        return if $jci_CategoryProperties;
        $jci_CategoryProperties = True;
    }
    method jsget_MAXDEPTH() is rw { $jci_CategoryProperties or org::allbinary::business::category::properties::CategoryProperties.jclinit; $jsf_CategoryProperties__MAXDEPTH }

    method initFields_CategoryProperties() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_CategoryProperties_1($name is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_CategoryProperties();
        $!jf_category = $name;
        self;
    }
    multi method jinit_CategoryProperties_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_CategoryProperties();
        $!jf_category = JR.c('org::allbinary::business::category::CategoryUtil').getNameFromNode_1($node);
        self;
    }
    multi method jinit_CategoryProperties_1($categoryPropertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_CategoryProperties();
        $!jf_category = JR.newString($categoryPropertiesHashMap.get_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME));
        self;
    }
    method isRealRoot_0() {
        return False;
    }
    method isRoot_0() {
        return False;
    }
    method getKey_0() {
        return self.getValue_0();
    }
    method getValue_0() {
        return $!jf_category;
    }
    method getPath_1($categoryHierarchyInterface is copy) {
        my $abPathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
        my $pathStringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $nextParentCategoryInterface = $categoryHierarchyInterface.getParent_0();
        if ((!JR.same(self, $nextParentCategoryInterface.getProperties_0()))) {
            my $depthIndex = 0;
            while ((($nextParentCategoryInterface).defined)) {
                if ($nextParentCategoryInterface.getProperties_0().isRealRoot_0()) {
                    last;
                }
                if ($nextParentCategoryInterface.getProperties_0().isRoot_0()) {
                    $list.addAt_2(0, $nextParentCategoryInterface.getPath_0().toString_0());
                } else {
                    $pathStringBuffer.delete_2(0, $pathStringBuffer.length_0());
                    $list.addAt_2(0, $pathStringBuffer.append_1($abPathData.jf_SEPARATOR).append_1($nextParentCategoryInterface.getProperties_0().getValue_0()).toString_0());
                }
                if ((JR.same($nextParentCategoryInterface, $nextParentCategoryInterface.getHierarchy_0().getParent_0()))) {
                    last;
                }
                $nextParentCategoryInterface = $nextParentCategoryInterface.getHierarchy_0().getParent_0();
                JR.inc('INT', $depthIndex, 1);
                if (($depthIndex > $jsf_CategoryProperties__MAXDEPTH)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Probably Major Error'));
                }
            }
        }
        $pathStringBuffer.delete_2(0, $pathStringBuffer.length_0());
        $pathStringBuffer.append_1($abPathData.jf_SEPARATOR).append_1(self.getValue_0());
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $pathStringBuffer.append_1($list.get_1($index));
        }
        }
        $pathStringBuffer.append_1($abPathData.jf_SEPARATOR);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $!jf_logUtil.putF_3((JR.s('path = ') ~ JR.s($pathStringBuffer.toString_0())), self, 'getPath');
        }
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($pathStringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method getFileName_0() {
        return (JR.s((JR.str(self.getValue_0()) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP))) ~ JR.s(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_UNCRYPTED_EXTENSION));
    }
    method getWebAppPath_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Root'));
    }
    method setValue_1($value is copy) {
        $!jf_category = $value;
    }
    method isValid_0() {
        my $returnBoolean = False;
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($!jf_category, 1, JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING)) {
            $returnBoolean = True;
        }
        return $returnBoolean;
    }
    method toHashMap_0() {
        my $categoryHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $categoryHashMap.put_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME, $!jf_category);
        return $categoryHashMap;
    }
    method toVector_0() {
        my $categoryVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $categoryVector.add_1($!jf_category);
        return $categoryVector;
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
}


JR.register('org::allbinary::business::category::properties::CategoryProperties', org::allbinary::business::category::properties::CategoryProperties);


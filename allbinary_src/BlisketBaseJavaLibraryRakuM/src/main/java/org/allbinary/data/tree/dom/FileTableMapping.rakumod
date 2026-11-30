# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_FileTableMapping;

class org::allbinary::data::tree::dom::FileTableMapping is java::lang::Object does org::allbinary::data::tables::TableMappingInterface {
    has $.jf_file is rw = Any;

    submethod TWEAK() { $jci_FileTableMapping or org::allbinary::data::tree::dom::FileTableMapping.jclinit; }

    method jclinit() {
        return if $jci_FileTableMapping;
        $jci_FileTableMapping = True;
    }

    method initFields_FileTableMapping() {
        self;
    }
    method jinit_FileTableMapping_1($file is copy) {
        self.jinit_Object_0();
        self.initFields_FileTableMapping();
        $!jf_file = $file;
        self;
    }
    method getKey_0() {
        return $!jf_file.getPath_0();
    }
    method toVector_0() {
        my $filePropertyVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $filePropertyVector.add_1($!jf_file.getAbsolutePath_0());
        $filePropertyVector.add_1($!jf_file.getCanonicalPath_0());
        $filePropertyVector.add_1($!jf_file.getName_0());
        $filePropertyVector.add_1($!jf_file.getParent_0());
        $filePropertyVector.add_1($!jf_file.getPath_0());
        return $filePropertyVector;
    }
    method toHashMap_0() {
        my $filePropertyHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $pathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
        my $pathUtil = JR.c('org::allbinary::logic::io::path::PathUtil').getInstance_0();
        my $rootFileName = $pathData.getNameFromPath_1($pathUtil.getWithoutExtension_1($!jf_file.getPath_0()));
        my $fileData = JR.c('org::allbinary::logic::io::file::FileData').getInstance_0();
        $filePropertyHashMap.put_2($fileData.jf_ROOT_NAME, $rootFileName);
        $filePropertyHashMap.put_2($fileData.jf_ISFILE, JR.c('java::lang::Boolean').valueOf_1($!jf_file.isFile_0()).toString_0());
        $filePropertyHashMap.put_2($fileData.jf_ISDIRECTORY, JR.c('java::lang::Boolean').valueOf_1($!jf_file.isDirectory_0()).toString_0());
        $filePropertyHashMap.put_2($fileData.jf_ISHIDDEN, JR.c('java::lang::Boolean').valueOf_1($!jf_file.isHidden_0()).toString_0());
        $filePropertyHashMap.put_2($fileData.jf_ISABSOLUTE, JR.c('java::lang::Boolean').valueOf_1($!jf_file.isAbsolute_0()).toString_0());
        $filePropertyHashMap.put_2($fileData.jf_ABSOLUTE_PATH, $!jf_file.getAbsolutePath_0());
        $filePropertyHashMap.put_2($fileData.jf_CANONICAL_PATH, $!jf_file.getCanonicalPath_0());
        $filePropertyHashMap.put_2($fileData.jf_NAME, $!jf_file.getName_0());
        $filePropertyHashMap.put_2($fileData.jf_PARENT, $!jf_file.getParent_0());
        $filePropertyHashMap.put_2($fileData.jf_PATH, $!jf_file.getPath_0());
        return $filePropertyHashMap;
    }
}


JR.register('org::allbinary::data::tree::dom::FileTableMapping', org::allbinary::data::tree::dom::FileTableMapping);


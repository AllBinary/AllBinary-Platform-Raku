# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::io::file::AbFileInterface;
my $jci_AbFile;
my $jsf_AbFile__NULL_FILE = Any;

class org::allbinary::logic::io::file::AbFile is java::lang::Object does org::allbinary::logic::io::file::AbFileInterface {
    has $.jf_file is rw = Any;

    submethod TWEAK() { $jci_AbFile or org::allbinary::logic::io::file::AbFile.jclinit; }

    method jclinit() {
        return if $jci_AbFile;
        $jci_AbFile = True;
        $jsf_AbFile__NULL_FILE = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromRawPath_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method jsget_NULL_FILE() is rw { $jci_AbFile or org::allbinary::logic::io::file::AbFile.jclinit; $jsf_AbFile__NULL_FILE }

    method initFields_AbFile() {
        self;
    }
    method createAbFileWithChild_2($file is copy, $childPathName is copy) {
        $jci_AbFile or org::allbinary::logic::io::file::AbFile.jclinit;
        return JR.c('org::allbinary::logic::io::file::AbFile').new.jinit_AbFile_1(JR.c('java::io::File').new.jinit_File_2($file.getFile_0(), $childPathName));
    }
    method createAbFile_1($filePath is copy) {
        $jci_AbFile or org::allbinary::logic::io::file::AbFile.jclinit;
        return JR.c('org::allbinary::logic::io::file::AbFile').new.jinit_AbFile_1(JR.c('java::io::File').new.jinit_File_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($filePath, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING).toFileSystemString_0()));
    }
    method createAbFilePathAndName_2($filePath is copy, $fileName is copy) {
        $jci_AbFile or org::allbinary::logic::io::file::AbFile.jclinit;
        return JR.c('org::allbinary::logic::io::file::AbFile').new.jinit_AbFile_1(JR.c('java::io::File').new.jinit_File_2(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($filePath, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING).toFileSystemString_0(), $fileName));
    }
    method createAbFileFromAbPath_1($abPath is copy) {
        $jci_AbFile or org::allbinary::logic::io::file::AbFile.jclinit;
        return JR.c('org::allbinary::logic::io::file::AbFile').new.jinit_AbFile_1(JR.c('java::io::File').new.jinit_File_1($abPath.toFileSystemString_0()));
    }
    method createAbFileFromRawPath_1($filePath is copy) {
        $jci_AbFile or org::allbinary::logic::io::file::AbFile.jclinit;
        return JR.c('org::allbinary::logic::io::file::AbFile').new.jinit_AbFile_1(JR.c('java::io::File').new.jinit_File_1($filePath));
    }
    method jinit_AbFile_1($file is copy) {
        self.jinit_Object_0();
        self.initFields_AbFile();
        $!jf_file = $file;
        self;
    }
    method getFile_0() {
        return $!jf_file;
    }
    method getName_0() {
        return $!jf_file.getName_0();
    }
    method getParent_0() {
        return $!jf_file.getParent_0();
    }
    method getParentFile_0() {
        return $!jf_file.getParentFile_0();
    }
    method getPath_0() {
        return $!jf_file.getPath_0();
    }
    method isAbsolute_0() {
        return $!jf_file.isAbsolute_0();
    }
    method getAbsolutePath_0() {
        return $!jf_file.getAbsolutePath_0();
    }
    method getAbsoluteFile_0() {
        return $!jf_file.getAbsoluteFile_0();
    }
    method getCanonicalPath_0() {
        return $!jf_file.getCanonicalPath_0();
    }
    method getCanonicalFile_0() {
        return $!jf_file.getCanonicalFile_0();
    }
    method toURI_0() {
        return $!jf_file.toURI_0();
    }
    method canRead_0() {
        return $!jf_file.canRead_0();
    }
    method canWrite_0() {
        return $!jf_file.canWrite_0();
    }
    method exists_0() {
        return $!jf_file.exists_0();
    }
    method isDirectory_0() {
        return $!jf_file.isDirectory_0();
    }
    method isFile_0() {
        return $!jf_file.isFile_0();
    }
    method isHidden_0() {
        return $!jf_file.isHidden_0();
    }
    method lastModified_0() {
        return $!jf_file.lastModified_0();
    }
    method length_0() {
        return $!jf_file.length_0();
    }
    method createNewFile_0() {
        return $!jf_file.createNewFile_0();
    }
    method delete_0() {
        return $!jf_file.delete_0();
    }
    method deleteOnExit_0() {
        $!jf_file.deleteOnExit_0();
    }
    method list_0() {
        return $!jf_file.list_0();
    }
    method listWithFilter_1($filter is copy) {
        return $!jf_file.list_1($filter);
    }
    method listFiles_0() {
        return $!jf_file.listFiles_0();
    }
    method listFilesFileNameFilter_1($filter is copy) {
        return $!jf_file.listFiles_1($filter);
    }
    method listFilesFileFilter_1($filter is copy) {
        return $!jf_file.listFiles_1($filter);
    }
    method mkdir_0() {
        return $!jf_file.mkdir_0();
    }
    method mkdirs_0() {
        return $!jf_file.mkdirs_0();
    }
    method renameTo_1($dest is copy) {
        return $!jf_file.renameTo_1($dest.getFile_0());
    }
    method setLastModified_1($time is copy) {
        return $!jf_file.setLastModified_1($time);
    }
    method setReadOnly_0() {
        return $!jf_file.setReadOnly_0();
    }
    method setWritable_2($writable is copy, $ownerOnly is copy) {
        return $!jf_file.setExecutable_2($writable, $ownerOnly);
    }
    method setWritable_1($writable is copy) {
        return $!jf_file.setWritable_1($writable);
    }
    method setReadable_2($readable is copy, $ownerOnly is copy) {
        return $!jf_file.setReadable_2($readable, $ownerOnly);
    }
    method setReadable_1($readable is copy) {
        return $!jf_file.setReadable_1($readable);
    }
    method setExecutable_2($executable is copy, $ownerOnly is copy) {
        return $!jf_file.setExecutable_2($executable, $ownerOnly);
    }
    method setExecutable_1($executable is copy) {
        return $!jf_file.setExecutable_1($executable);
    }
    method canExecute_0() {
        return $!jf_file.canExecute_0();
    }
    method getTotalSpace_0() {
        return $!jf_file.getTotalSpace_0();
    }
    method getFreeSpace_0() {
        return $!jf_file.getFreeSpace_0();
    }
    method getUsableSpace_0() {
        return $!jf_file.getUsableSpace_0();
    }
    method compareTo_1($pathname is copy) {
        return $!jf_file.compareTo_1($pathname);
    }
    method equals_1($obj is copy) {
        return JR.c('org::allbinary::TsUtil').getInstance_0().equalsNotstring_2($!jf_file, $obj);
    }
    method hashCode_0() {
        return $!jf_file.hashCode_0();
    }
    method toString_0() {
        return $!jf_file.toString_0();
    }
}


JR.register('org::allbinary::logic::io::file::AbFile', org::allbinary::logic::io::file::AbFile);


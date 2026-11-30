# Generated Code Do Not Modify
# package org.allbinary.logic.io.path
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbPathData;
my $jsf_AbPathData__instance = Any;

class org::allbinary::logic::io::path::AbPathData is java::lang::Object {
    has $.jf_EXTENSION_SEP is rw = Any;
    has $.jf_SEPARATORCHAR is rw = 0;
    has $.jf_SEPARATOR is rw = Any;

    submethod TWEAK() { $jci_AbPathData or org::allbinary::logic::io::path::AbPathData.jclinit; }

    method jclinit() {
        return if $jci_AbPathData;
        $jci_AbPathData = True;
        $jsf_AbPathData__instance = JR.c('org::allbinary::logic::io::path::AbPathData').new.jinit_AbPathData_0();
    }
    method jsget_instance() is rw { $jci_AbPathData or org::allbinary::logic::io::path::AbPathData.jclinit; $jsf_AbPathData__instance }

    method initFields_AbPathData() {
        $!jf_EXTENSION_SEP = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_PERIOD;
        $!jf_SEPARATORCHAR = 47;
        $!jf_SEPARATOR = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_FORWARD_SLASH;
        self;
    }
    method getInstance_0() {
        $jci_AbPathData or org::allbinary::logic::io::path::AbPathData.jclinit;
        return $jsf_AbPathData__instance;
    }
    method jinit_AbPathData_0() {
        self.jinit_Object_0();
        self.initFields_AbPathData();
        self;
    }
    method getExtensionIndex_1($filePath is copy) {
        my $indexOfFileExtensionDelmiter = $filePath.lastIndexOf_1($!jf_EXTENSION_SEP);
        my $indexOfLatDelimiter = $filePath.lastIndexOf_1($!jf_SEPARATORCHAR);
        if (($indexOfFileExtensionDelmiter < 0)) {
            return JR.i32(-1);
        }
        if (($indexOfFileExtensionDelmiter < $indexOfLatDelimiter)) {
            return JR.i32(-1);
        }
        return $indexOfFileExtensionDelmiter;
    }
    method getExtensionWithDot_1($filePath is copy) {
        my $indexOfFileExtensionDelmiter = self.getExtensionIndex_1($filePath);
        my $extension = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        if (($indexOfFileExtensionDelmiter >= 0)) {
            $extension = $filePath.substring_1($indexOfFileExtensionDelmiter);
        }
        return $extension;
    }
    method getExtension_1($filePath is copy) {
        my $indexOfFileExtensionDelmiter = self.getExtensionIndex_1($filePath);
        my $extension = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        if (($indexOfFileExtensionDelmiter >= 0)) {
            $extension = $filePath.substring_1(JR.i32($indexOfFileExtensionDelmiter + 1));
        }
        return $extension;
    }
    method getNameFromPath_1($path is copy) {
        my $endIndex = $path.lastIndexOf_1($!jf_SEPARATORCHAR);
        if (($endIndex < 0)) {
            $endIndex = $path.lastIndexOf_1(JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0().jf_SEPARATORCHAR);
        }
        if (($endIndex < 0)) {
            return $path;
        }
        if (($path.length_0() == JR.i32($endIndex + 1))) {
            my $categoryName = $path.substring_2(0, $endIndex);
            return self.getNameFromPath_1($categoryName);
        } else {
            my $categoryName = $path.substring_1(JR.i32($endIndex + 1));
            return $categoryName;
        }
    }
    method removeNameFromPath_1($path is copy) {
        my $endIndex = $path.lastIndexOf_1($!jf_SEPARATORCHAR);
        if (($endIndex < 0)) {
            $endIndex = $path.lastIndexOf_1(JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0().jf_SEPARATORCHAR);
        }
        if (($endIndex < 0)) {
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        }
        if (($path.length_0() == JR.i32($endIndex + 1))) {
            return self.removeNameFromPath_1($path.substring_2(0, JR.i32($endIndex - 1)));
        } else {
            my $pathWithoutName = $path.substring_2(0, $endIndex);
            return $pathWithoutName;
        }
    }
}


JR.register('org::allbinary::logic::io::path::AbPathData', org::allbinary::logic::io::path::AbPathData);


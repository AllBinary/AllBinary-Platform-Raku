# Generated Code Do Not Modify
# package org.allbinary.logic.io.path
use v6.d;
need JR;
need java::lang::Object;
my $jci_PathUtil;
my $jsf_PathUtil__instance = Any;

class org::allbinary::logic::io::path::PathUtil is java::lang::Object {
    has $.jf_abPathData is rw = Any;
    has $.jf_filePathData is rw = Any;

    submethod TWEAK() { $jci_PathUtil or org::allbinary::logic::io::path::PathUtil.jclinit; }

    method jclinit() {
        return if $jci_PathUtil;
        $jci_PathUtil = True;
        $jsf_PathUtil__instance = JR.c('org::allbinary::logic::io::path::PathUtil').new.jinit_PathUtil_0();
    }
    method jsget_instance() is rw { $jci_PathUtil or org::allbinary::logic::io::path::PathUtil.jclinit; $jsf_PathUtil__instance }

    method initFields_PathUtil() {
        $!jf_abPathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
        $!jf_filePathData = JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_PathUtil or org::allbinary::logic::io::path::PathUtil.jclinit;
        return $jsf_PathUtil__instance;
    }
    method jinit_PathUtil_0() {
        self.jinit_Object_0();
        self.initFields_PathUtil();
        self;
    }
    method getExtensionWithAbFilePath_1($abFilePath is copy) {
        return $!jf_abPathData.getExtension_1($abFilePath.toString_0());
    }
    method getExtensionWithAbPath_1($abPath is copy) {
        return $!jf_abPathData.getExtension_1($abPath.toString_0());
    }
    method getWithoutExtensionWithAbFilePath_1($abFilePath is copy) {
        return self.getWithoutExtension_1($abFilePath.toString_0());
    }
    method getWithoutExtensionWithAbPath_1($abPath is copy) {
        return self.getWithoutExtension_1($abPath.toString_0());
    }
    method getWithoutExtension_1($filePath is copy) {
        my $indexOfFileExtensionDelmiter = $!jf_abPathData.getExtensionIndex_1($filePath);
        my $pathWithoutExtension = $filePath;
        if (($indexOfFileExtensionDelmiter >= 0)) {
            $pathWithoutExtension = $filePath.substring_2(0, $indexOfFileExtensionDelmiter);
        }
        return $pathWithoutExtension;
    }
    method isValid_1($path is copy) {
        if (self.isValidStart_1($path)) {
            if (self.isValidEnd_1($path)) {
                return True;
            }
        }
        return False;
    }
    method isValidStart_1($path is copy) {
        if ((($path.charAt_1(0) == $!jf_abPathData.jf_SEPARATORCHAR) || ($path.charAt_1(0) == 46))) {
            return True;
        } else {
            return False;
        }
    }
    method isValidEnd_1($path is copy) {
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ($stringValidationUtil.isEmpty_1($path)) {
            return False;
        }
        if (($path.charAt_1(JR.i32($path.length_0() - 1)) == $!jf_abPathData.jf_SEPARATORCHAR)) {
            return True;
        } else {
            return False;
        }
    }
    method adjustStart_1($path is copy) {
        if ((!self.isValidStart_1($path))) {
            $path = (JR.s($!jf_abPathData.jf_SEPARATOR) ~ JR.s($path));
        }
        return $path;
    }
    method adjustEnd_1($path is copy) {
        if ((!self.isValidEnd_1($path))) {
            $path = (JR.s($path) ~ JR.s($!jf_abPathData.jf_SEPARATOR));
        }
        return $path;
    }
    method adjust_1($path is copy) {
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ($stringValidationUtil.isEmpty_1($path)) {
            return $!jf_abPathData.jf_SEPARATOR;
        }
        if (($path.indexOf_1("\\") >= 0)) {
            $path = $path.replace_2(92, $!jf_abPathData.jf_SEPARATORCHAR);
        }
        return $path;
    }
    method removeNameFromPath_1($path is copy) {
        my $endIndex = $path.lastIndexOf_1($!jf_abPathData.jf_SEPARATOR);
        if (($endIndex < 0)) {
            $endIndex = $path.lastIndexOf_1($!jf_filePathData.jf_SEPARATORCHAR);
        }
        if (($endIndex < 0)) {
            return JR.c('org::allbinary::logic::io::path::AbPath').createAbPath_0();
        }
        if (($path.length_0() == JR.i32($endIndex + 1))) {
            return self.removeNameFromPath_1($path.substring_2(0, JR.i32($endIndex - 1)));
        } else {
            my $pathWithoutName = $path.substring_2(0, $endIndex);
            return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($pathWithoutName, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        }
    }
}


JR.register('org::allbinary::logic::io::path::PathUtil', org::allbinary::logic::io::path::PathUtil);


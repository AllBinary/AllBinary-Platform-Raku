# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.path
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbPathUtilOld;
my $jsf_AbPathUtilOld__instance = Any;
my $jsf_AbPathUtilOld__MIN = 4;

class org::allbinary::logic::io::file::path::AbPathUtilOld is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_abPathData is rw = Any;
    has $.jf_filePathData is rw = Any;

    submethod TWEAK() { $jci_AbPathUtilOld or org::allbinary::logic::io::file::path::AbPathUtilOld.jclinit; }

    method jclinit() {
        return if $jci_AbPathUtilOld;
        $jci_AbPathUtilOld = True;
        $jsf_AbPathUtilOld__instance = JR.c('org::allbinary::logic::io::file::path::AbPathUtilOld').new.jinit_AbPathUtilOld_0();
    }
    method jsget_instance() is rw { $jci_AbPathUtilOld or org::allbinary::logic::io::file::path::AbPathUtilOld.jclinit; $jsf_AbPathUtilOld__instance }
    method jsget_MIN() is rw { $jci_AbPathUtilOld or org::allbinary::logic::io::file::path::AbPathUtilOld.jclinit; $jsf_AbPathUtilOld__MIN }

    method initFields_AbPathUtilOld() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abPathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
        $!jf_filePathData = JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_AbPathUtilOld or org::allbinary::logic::io::file::path::AbPathUtilOld.jclinit;
        return $jsf_AbPathUtilOld__instance;
    }
    method jinit_AbPathUtilOld_0() {
        self.jinit_Object_0();
        self.initFields_AbPathUtilOld();
        self;
    }
    multi method getExtension_1($abFilePath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbFilePath')) }) {
        return self.getExtension_1($abFilePath.toString_0());
    }
    multi method getExtension_1($abPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        return self.getExtension_1($abPath.toString_0());
    }
    multi method getExtension_1($filePath is copy where { !.defined || $_ ~~ Str }) {
        if (($filePath.length_0() < $jsf_AbPathUtilOld__MIN)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Could not be a file path since its less that 4 characters'));
        }
        my $beginIndex = JR.i32($filePath.length_0() - $jsf_AbPathUtilOld__MIN);
        my $extension = $filePath.substring_1(JR.i32($beginIndex + 1));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('FileExtension: ') ~ JR.s($extension)), self, 'getExtension()');
        }
        return $extension;
    }
    multi method getWithoutExtension_1($abFilePath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbFilePath')) }) {
        return self.getWithoutExtension_1($abFilePath.toString_0());
    }
    multi method getWithoutExtension_1($abPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        return self.getWithoutExtension_1($abPath.toString_0());
    }
    multi method getWithoutExtension_1($filePath is copy where { !.defined || $_ ~~ Str }) {
        if (($filePath.length_0() < $jsf_AbPathUtilOld__MIN)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Could not be a file path since its less that 4 characters'));
        }
        my $endIndex = JR.i32($filePath.length_0() - $jsf_AbPathUtilOld__MIN);
        my $pathWithoutExtension = $filePath.substring_2(0, $endIndex);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('FileWithoutExtension: ') ~ JR.s($pathWithoutExtension)), self, 'getWithoutExtension()');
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
        if (($path.charAt_1(0) == $!jf_abPathData.jf_SEPARATORCHAR)) {
            return True;
        } else {
            return False;
        }
    }
    method isValidEnd_1($path is copy) {
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($path)) {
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
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($path)) {
            return $!jf_abPathData.jf_SEPARATOR;
        }
        if (($path.indexOf_1("\\") >= 0)) {
            $path = $path.replace_2(92, $!jf_abPathData.jf_SEPARATORCHAR);
        }
        return $path;
    }
    method getNameFromPath_1($categoryPath is copy) {
        my $endIndex = $categoryPath.lastIndexOf_1($!jf_abPathData.jf_SEPARATOR);
        if (($endIndex < 0)) {
            $endIndex = $categoryPath.lastIndexOf_1($!jf_filePathData.jf_SEPARATORCHAR);
        }
        if (($endIndex < 0)) {
            return $categoryPath;
        }
        if (($categoryPath.length_0() == JR.i32($endIndex + 1))) {
            my $categoryName = $categoryPath.substring_2(0, $endIndex);
            return self.getNameFromPath_1($categoryName);
        } else {
            my $categoryName = $categoryPath.substring_1(JR.i32($endIndex + 1));
            return $categoryName;
        }
    }
    method removeNameFromPath_1($categoryPath is copy) {
        my $endIndex = $categoryPath.lastIndexOf_1($!jf_abPathData.jf_SEPARATOR);
        if (($endIndex < 0)) {
            $endIndex = $categoryPath.lastIndexOf_1($!jf_filePathData.jf_SEPARATORCHAR);
        }
        if (($endIndex < 0)) {
            return JR.c('org::allbinary::logic::io::path::AbPath').createAbPath_0();
        }
        if (($categoryPath.length_0() == JR.i32($endIndex + 1))) {
            return self.removeNameFromPath_1($categoryPath.substring_2(0, JR.i32($endIndex - 1)));
        } else {
            my $categoryName = $categoryPath.substring_2(0, $endIndex);
            return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($categoryName, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        }
    }
}


JR.register('org::allbinary::logic::io::file::path::AbPathUtilOld', org::allbinary::logic::io::file::path::AbPathUtilOld);


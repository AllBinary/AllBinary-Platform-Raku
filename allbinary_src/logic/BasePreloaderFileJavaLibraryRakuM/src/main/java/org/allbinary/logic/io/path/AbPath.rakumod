# Generated Code Do Not Modify
# package org.allbinary.logic.io.path
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbPath;
my $jsf_AbPath__NETWORK_SEP = ':/';

class org::allbinary::logic::io::path::AbPath is java::lang::Object {
    has $.jf_commonSeps is rw = Any;
    has $.jf_abPathData is rw = Any;
    has $.jf_abPathUtil is rw = Any;
    has $.jf_EMPTY_STRING is rw = Any;
    has $.jf_schema is rw = Any;
    has $.jf_path is rw = Any;
    has $.jf_nameP is rw = Any;
    has $.jf_hasSchemaP is rw = False;
    has $.jf_numberOfSeps is rw = 0;

    submethod TWEAK() { $jci_AbPath or org::allbinary::logic::io::path::AbPath.jclinit; }

    method jclinit() {
        return if $jci_AbPath;
        $jci_AbPath = True;
    }
    method jsget_NETWORK_SEP() is rw { $jci_AbPath or org::allbinary::logic::io::path::AbPath.jclinit; $jsf_AbPath__NETWORK_SEP }

    method initFields_AbPath() {
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_abPathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
        $!jf_abPathUtil = JR.c('org::allbinary::logic::io::path::PathUtil').getInstance_0();
        $!jf_EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_schema = $!jf_EMPTY_STRING;
        $!jf_path = $!jf_EMPTY_STRING;
        $!jf_nameP = $!jf_EMPTY_STRING;
        $!jf_hasSchemaP = False;
        $!jf_numberOfSeps = 0;
        self;
    }
    method createAbPath_0() {
        $jci_AbPath or org::allbinary::logic::io::path::AbPath.jclinit;
        {
            my $EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($EMPTY_STRING, $EMPTY_STRING);
            CATCH { default {
                my $jcaughtN67001 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67001, JR.c('java::lang::Exception'))) {
                    my $ex = $jcaughtN67001;
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                } else {
                    JR.throw($jcaughtN67001);
                }
            } }
        }
    }
    method jinit_AbPath_2($aPath is copy, $name is copy) {
        self.jinit_Object_0();
        self.initFields_AbPath();
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ((!$stringValidationUtil.isEmpty_1($aPath))) {
            $!jf_schema = self.getSchema_1($aPath);
            $!jf_nameP = $name;
            $!jf_path = $!jf_abPathUtil.adjustEnd_1($!jf_abPathUtil.adjust_1(self.getPathFromPath_1($aPath)));
        } else {
            self.init_0();
            if ((!$stringValidationUtil.isEmpty_1($name))) {
                $!jf_nameP = $name;
            }
        }
        self;
    }
    method init_0() {
        $!jf_schema = $!jf_EMPTY_STRING;
        self.setPath_1($!jf_abPathData.jf_SEPARATOR);
        $!jf_nameP = $!jf_EMPTY_STRING;
    }
    method getSchema_1($aPath is copy) {
        my $beginIndex = $aPath.indexOf_1($!jf_commonSeps.jf_COLON);
        if (($beginIndex >= 0)) {
            $!jf_hasSchemaP = True;
            return $aPath.substring_2(0, $beginIndex);
        }
        $!jf_hasSchemaP = False;
        return $!jf_EMPTY_STRING;
    }
    method hasSchema_0() {
        return $!jf_hasSchemaP;
    }
    method getPathFromPath_1($aPath is copy) {
        my $filePathData = JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0();
        my $tempPath = $aPath;
        if ((!self.hasSchema_0())) {
            $tempPath = $!jf_abPathUtil.adjustStart_1($tempPath);
        } else {
            my $beginIndex = $tempPath.indexOf_1($!jf_commonSeps.jf_COLON);
            if (($beginIndex >= 0)) {
                JR.inc('INT', $beginIndex, 1);
                while ((($tempPath.charAt_1($beginIndex) == $!jf_abPathData.jf_SEPARATORCHAR) || ($tempPath.charAt_1($beginIndex) == $filePathData.jf_SEPARATORCHAR))) {
                    JR.inc('INT', $beginIndex, 1);
                    JR.inc('INT', $!jf_numberOfSeps, 1);
                    if (($!jf_numberOfSeps > 2)) {
                        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Should Not Have More Than Two Seps'));
                    }
                }
                $tempPath = $tempPath.substring_2($beginIndex, $tempPath.length_0());
            }
        }
        return $tempPath;
    }
    method setName_1($name is copy) {
        $!jf_nameP = $name;
    }
    method getName_0() {
        return $!jf_nameP;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if (self.hasSchema_0()) {
            $stringBuffer.append_1($!jf_schema);
            $stringBuffer.append_1($jsf_AbPath__NETWORK_SEP);
        }
        $stringBuffer.append_1(self.getPath_0());
        $stringBuffer.append_1($!jf_nameP);
        return $stringBuffer.toString_0();
    }
    method toFileSystemString_0() {
        if (self.hasSchema_0()) {
            my $filePathData = JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($!jf_schema);
            $stringBuffer.append_1($!jf_commonSeps.jf_COLON);
            $stringBuffer.append_1($filePathData.jf_PATH_START);
            $stringBuffer.append_1(JR.c('org::allbinary::logic::io::file::FilePathUtil').adjust_1(self.getPath_0()));
            $stringBuffer.append_1($!jf_nameP);
            return $stringBuffer.toString_0();
        } else {
            return (JR.s(JR.c('org::allbinary::logic::io::file::FilePathUtil').adjust_1(self.getPath_0())) ~ JR.s($!jf_nameP));
        }
    }
    method getPath_0() {
        return $!jf_path;
    }
    method setPath_1($path is copy) {
        $!jf_path = $path;
    }
}


JR.register('org::allbinary::logic::io::path::AbPath', org::allbinary::logic::io::path::AbPath);


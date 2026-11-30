# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
my $jci_PATH_GLOBALS;
my $jsf_PATH_GLOBALS__instance = Any;

class org::allbinary::globals::PATH_GLOBALS is java::lang::Object {
    has $.jf_DATA_PATH is rw = Any;
    has $.jf_INIT_PATH is rw = Any;
    has $.jf_VIEWS_PATH is rw = Any;
    has $.jf_LOG_PATH is rw = Any;
    has $.jf_BACKUP_PATH is rw = Any;

    submethod TWEAK() { $jci_PATH_GLOBALS or org::allbinary::globals::PATH_GLOBALS.jclinit; }

    method jclinit() {
        return if $jci_PATH_GLOBALS;
        $jci_PATH_GLOBALS = True;
        $jsf_PATH_GLOBALS__instance = JR.c('org::allbinary::globals::PATH_GLOBALS').new.jinit_PATH_GLOBALS_0();
    }
    method jsget_instance() is rw { $jci_PATH_GLOBALS or org::allbinary::globals::PATH_GLOBALS.jclinit; $jsf_PATH_GLOBALS__instance }

    method initFields_PATH_GLOBALS() {
        self;
    }
    method getInstance_0() {
        $jci_PATH_GLOBALS or org::allbinary::globals::PATH_GLOBALS.jclinit;
        return $jsf_PATH_GLOBALS__instance;
    }
    method jinit_PATH_GLOBALS_0() {
        self.jinit_Object_0();
        self.initFields_PATH_GLOBALS();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $abPathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
        $stringBuffer.append_1('data');
        $stringBuffer.append_1($abPathData.jf_SEPARATOR);
        $!jf_DATA_PATH = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($!jf_DATA_PATH);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_INIT);
        $stringBuffer.append_1($abPathData.jf_SEPARATOR);
        $!jf_INIT_PATH = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($!jf_DATA_PATH);
        $stringBuffer.append_1('log');
        $stringBuffer.append_1($abPathData.jf_SEPARATOR);
        $!jf_LOG_PATH = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($!jf_DATA_PATH);
        $stringBuffer.append_1('backup');
        $stringBuffer.append_1($abPathData.jf_SEPARATOR);
        $!jf_BACKUP_PATH = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($!jf_INIT_PATH);
        $stringBuffer.append_1('views');
        $stringBuffer.append_1($abPathData.jf_SEPARATOR);
        $!jf_VIEWS_PATH = $stringBuffer.toString_0();
        self;
    }
}


JR.register('org::allbinary::globals::PATH_GLOBALS', org::allbinary::globals::PATH_GLOBALS);


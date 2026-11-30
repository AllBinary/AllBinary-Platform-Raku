# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
my $jci_FREEBLISKET_PATH_GLOBALS;
my $jsf_FREEBLISKET_PATH_GLOBALS__instance = Any;

class org::allbinary::globals::FREEBLISKET_PATH_GLOBALS is java::lang::Object {
    has $.jf_INSTALLPATH is rw = Any;
    has $.jf_XSLPATH is rw = Any;
    has $.jf_TEMPLATEPATH is rw = Any;
    has $.jf_STYLEPATH is rw = Any;
    has $.jf_THEMEPATH is rw = Any;
    has $.jf_DBINITPATH is rw = Any;
    has $.jf_LINEDATAPATH is rw = Any;
    has $.jf_CONFIGURATIONPATH is rw = Any;
    has $.jf_USERCONFIGURATIONPATH is rw = Any;
    has $.jf_CONTEXTCONFIGURATIONPATH is rw = Any;
    has $.jf_LICENSEERRORPAGE is rw = Any;
    has $.jf_ERRORPAGE is rw = Any;

    submethod TWEAK() { $jci_FREEBLISKET_PATH_GLOBALS or org::allbinary::globals::FREEBLISKET_PATH_GLOBALS.jclinit; }

    method jclinit() {
        return if $jci_FREEBLISKET_PATH_GLOBALS;
        $jci_FREEBLISKET_PATH_GLOBALS = True;
        $jsf_FREEBLISKET_PATH_GLOBALS__instance = JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').new.jinit_FREEBLISKET_PATH_GLOBALS_0();
    }
    method jsget_instance() is rw { $jci_FREEBLISKET_PATH_GLOBALS or org::allbinary::globals::FREEBLISKET_PATH_GLOBALS.jclinit; $jsf_FREEBLISKET_PATH_GLOBALS__instance }

    method initFields_FREEBLISKET_PATH_GLOBALS() {
        $!jf_TEMPLATEPATH = (JR.s('template') ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR));
        $!jf_STYLEPATH = (JR.s((JR.s($!jf_TEMPLATEPATH) ~ JR.s('style'))) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR));
        $!jf_THEMEPATH = (JR.s((JR.s($!jf_STYLEPATH) ~ JR.s('theme'))) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR));
        $!jf_DBINITPATH = (JR.s((JR.s(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH) ~ JR.s('db'))) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR));
        $!jf_LINEDATAPATH = (JR.s((JR.s(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH) ~ JR.s('lineData'))) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR));
        $!jf_LICENSEERRORPAGE = 'LicensingError.jsp';
        $!jf_ERRORPAGE = 'Error.jsp';
        self;
    }
    method getInstance_0() {
        $jci_FREEBLISKET_PATH_GLOBALS or org::allbinary::globals::FREEBLISKET_PATH_GLOBALS.jclinit;
        return $jsf_FREEBLISKET_PATH_GLOBALS__instance;
    }
    method jinit_FREEBLISKET_PATH_GLOBALS_0() {
        self.jinit_Object_0();
        self.initFields_FREEBLISKET_PATH_GLOBALS();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('install');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $!jf_INSTALLPATH = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH);
        $stringBuffer.append_1('views');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $!jf_XSLPATH = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($!jf_XSLPATH);
        $stringBuffer.append_1('configuration');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $!jf_CONFIGURATIONPATH = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($!jf_CONFIGURATIONPATH);
        $stringBuffer.append_1('user');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $!jf_USERCONFIGURATIONPATH = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1($!jf_CONFIGURATIONPATH);
        $stringBuffer.append_1('context');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $!jf_CONTEXTCONFIGURATIONPATH = $stringBuffer.toString_0();
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        self;
    }
}


JR.register('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS', org::allbinary::globals::FREEBLISKET_PATH_GLOBALS);


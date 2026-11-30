# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
my $jci_Globals;
my $jsf_Globals__instance = Any;

class org::allbinary::globals::Globals is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_Globals or org::allbinary::globals::Globals.jclinit; }

    method jclinit() {
        return if $jci_Globals;
        $jci_Globals = True;
        $jsf_Globals__instance = JR.c('org::allbinary::globals::Globals').new.jinit_Globals_0();
    }
    method jsget_instance() is rw { $jci_Globals or org::allbinary::globals::Globals.jclinit; $jsf_Globals__instance }

    method initFields_Globals() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_Globals or org::allbinary::globals::Globals.jclinit;
        return $jsf_Globals__instance;
    }
    method jinit_Globals_0() {
        self.jinit_Object_0();
        self.initFields_Globals();
        self;
    }
    method init_2($classLoader is copy, $pathString is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $appUrlGlobals = JR.c('org::allbinary::globals::AppUrlGlobals').new.jinit_AppUrlGlobals_0();
        $appUrlGlobals.setWebappPath_1($pathString);
        JR.c('org::allbinary::globals::URLGLOBALS').init_1($appUrlGlobals);
        JR.c('org::allbinary::logic::system::loader::WebappClassLoaderInfo').setLoader_1($classLoader);
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Setting Up AllBinary System Configuration Args: ');
        $stringBuffer.append_1($pathString);
        $stringBuffer.append_1(' ClassLoader: ');
        $stringBuffer.append_1(JR.getClass($classLoader).getName_0());
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $commonStrings.jf_INIT);
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ($stringValidationUtil.isEmpty_1($pathString)) {
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1('No Path Provided. Using Process Path: ');
            $stringBuffer.append_1($pathString);
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_EQUALS);
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $commonStrings.jf_INIT);
        }
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1('Webapp Path Set To: ');
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $commonStrings.jf_INIT);
    }
}


JR.register('org::allbinary::globals::Globals', org::allbinary::globals::Globals);


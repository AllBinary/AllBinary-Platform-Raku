# Generated Code Do Not Modify
# package org.allbinary.servlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_BlisketServletUtil;
my $jsf_BlisketServletUtil__instance = Any;

class org::allbinary::servlet::BlisketServletUtil is java::lang::Object {

    submethod TWEAK() { $jci_BlisketServletUtil or org::allbinary::servlet::BlisketServletUtil.jclinit; }

    method jclinit() {
        return if $jci_BlisketServletUtil;
        $jci_BlisketServletUtil = True;
        $jsf_BlisketServletUtil__instance = JR.c('org::allbinary::servlet::BlisketServletUtil').new.jinit_BlisketServletUtil_0();
    }
    method jsget_instance() is rw { $jci_BlisketServletUtil or org::allbinary::servlet::BlisketServletUtil.jclinit; $jsf_BlisketServletUtil__instance }

    method initFields_BlisketServletUtil() {
        self;
    }

    method jinit_BlisketServletUtil_0() {
        self.jinit_Object_0();
        self.initFields_BlisketServletUtil();
        self;
    }
    method getInstance_0() {
        $jci_BlisketServletUtil or org::allbinary::servlet::BlisketServletUtil.jclinit;
        return $jsf_BlisketServletUtil__instance;
    }
    method init_1($request is copy) {
        my $urlGlobals = JR.c('org::allbinary::globals::AppUrlGlobals').new.jinit_AppUrlGlobals_0();
        $urlGlobals.setWebappPath_1($request.getServletContext_0().getRealPath_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR));
        JR.c('org::allbinary::globals::URLGLOBALS').init_1($urlGlobals);
        JR.c('org::allbinary::logic::system::loader::WebappClassLoaderInfo').setLoader_1(JR.getClass(self).getClassLoader_0());
    }
}


JR.register('org::allbinary::servlet::BlisketServletUtil', org::allbinary::servlet::BlisketServletUtil);


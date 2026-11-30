# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_AppletUtil;
my $jsf_AppletUtil__applet = False;

class org::allbinary::AppletUtil is java::lang::Object {

    submethod TWEAK() { $jci_AppletUtil or org::allbinary::AppletUtil.jclinit; }

    method jclinit() {
        return if $jci_AppletUtil;
        $jci_AppletUtil = True;
    }
    method jsget_applet() is rw { $jci_AppletUtil or org::allbinary::AppletUtil.jclinit; $jsf_AppletUtil__applet }

    method initFields_AppletUtil() {
        self;
    }
    method jinit_AppletUtil_0() {
        self.jinit_Object_0();
        self.initFields_AppletUtil();
        self;
    }
    method setApplet_0() {
        $jci_AppletUtil or org::allbinary::AppletUtil.jclinit;
        $jsf_AppletUtil__applet = True;
    }
    method isAppletLoader_1($anyType is copy) {
        $jci_AppletUtil or org::allbinary::AppletUtil.jclinit;
        return $jsf_AppletUtil__applet;
    }
}


JR.register('org::allbinary::AppletUtil', org::allbinary::AppletUtil);


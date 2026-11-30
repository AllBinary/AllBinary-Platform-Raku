# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitInfoInterface;

role org::allbinary::business::init::InitInfoInterface {
}

class org::allbinary::business::init::InitInfoInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InitInfoInterface;
        $jci_InitInfoInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::business::init::InitInfoInterface', org::allbinary::business::init::InitInfoInterface);
JR.register('org::allbinary::business::init::InitInfoInterface_jstatics', org::allbinary::business::init::InitInfoInterface_jstatics);
#jdeclare: isTesting_0 getTesting_0 getTestHtmlPath_0 getMainPath_0 setTesting_1 setTestHtmlPath_1 setMainPath_1 isTestingValid_1 isTestHtmlPathValid_1 isMainPathValid_1


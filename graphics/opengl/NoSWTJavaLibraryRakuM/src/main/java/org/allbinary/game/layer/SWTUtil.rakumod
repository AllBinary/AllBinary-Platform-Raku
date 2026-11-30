# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_SWTUtil;
my $jsf_SWTUtil__isSWT = False;
my $jsf_SWTUtil__SWT = 'SWT';

class org::allbinary::game::layer::SWTUtil is java::lang::Object {

    submethod TWEAK() { $jci_SWTUtil or org::allbinary::game::layer::SWTUtil.jclinit; }

    method jclinit() {
        return if $jci_SWTUtil;
        $jci_SWTUtil = True;
    }
    method jsget_isSWT() is rw { $jci_SWTUtil or org::allbinary::game::layer::SWTUtil.jclinit; $jsf_SWTUtil__isSWT }
    method jsget_SWT() is rw { $jci_SWTUtil or org::allbinary::game::layer::SWTUtil.jclinit; $jsf_SWTUtil__SWT }

    method initFields_SWTUtil() {
        self;
    }

    method jinit_SWTUtil_0() {
        self.jinit_Object_0();
        self.initFields_SWTUtil();
        self;
    }
}


JR.register('org::allbinary::game::layer::SWTUtil', org::allbinary::game::layer::SWTUtil);


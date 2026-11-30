# Generated Code Do Not Modify
# package org.allbinary.business.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitInfo2;
my $jsf_InitInfo2__instance = Any;

class org::allbinary::business::init::InitInfo2 is java::lang::Object {
    has $.jf_directory is rw = Any;

    submethod TWEAK() { $jci_InitInfo2 or org::allbinary::business::init::InitInfo2.jclinit; }

    method jclinit() {
        return if $jci_InitInfo2;
        $jci_InitInfo2 = True;
        $jsf_InitInfo2__instance = JR.c('org::allbinary::business::init::InitInfo2').new.jinit_InitInfo2_0();
    }
    method jsget_instance() is rw { $jci_InitInfo2 or org::allbinary::business::init::InitInfo2.jclinit; $jsf_InitInfo2__instance }

    method initFields_InitInfo2() {
        $!jf_directory = JR.c('org::allbinary::logic::io::file::directory::Directory').getInstance_0();
        self;
    }

    method jinit_InitInfo2_0() {
        self.jinit_Object_0();
        self.initFields_InitInfo2();
        self;
    }
    method getInstance_0() {
        $jci_InitInfo2 or org::allbinary::business::init::InitInfo2.jclinit;
        return $jsf_InitInfo2__instance;
    }
    method isTestHtmlPathValid_1($value is copy) {
        return $!jf_directory.create_1($value);
    }
    method isMainPathValid_1($value is copy) {
        return $!jf_directory.create_1($value);
    }
}


JR.register('org::allbinary::business::init::InitInfo2', org::allbinary::business::init::InitInfo2);


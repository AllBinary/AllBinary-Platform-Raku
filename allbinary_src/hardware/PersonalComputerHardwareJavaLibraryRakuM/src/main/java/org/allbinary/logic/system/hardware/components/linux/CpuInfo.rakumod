# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
use v6.d;
need JR;
need java::lang::Object;
my $jci_CpuInfo;
my $jsf_CpuInfo__PROCESSOR = Any;
my $jsf_CpuInfo__VENDORID = Any;
my $jsf_CpuInfo__CPUFAMILY = Any;
my $jsf_CpuInfo__MODEL = Any;
my $jsf_CpuInfo__MODELNAME = Any;
my $jsf_CpuInfo__STEPPING = Any;
my $jsf_CpuInfo__CPUMHZ = Any;
my $jsf_CpuInfo__CACHESIZE = Any;
my $jsf_CpuInfo__FDIVBUG = Any;
my $jsf_CpuInfo__HLTBUG = Any;
my $jsf_CpuInfo__F00FBUG = Any;
my $jsf_CpuInfo__COMABUG = Any;
my $jsf_CpuInfo__FPU = Any;
my $jsf_CpuInfo__FPUEXCEPTION = Any;
my $jsf_CpuInfo__CPUIDLEVEL = Any;
my $jsf_CpuInfo__WP = Any;
my $jsf_CpuInfo__FLAGS = Any;
my $jsf_CpuInfo__BOGOMIPS = Any;

class org::allbinary::logic::system::hardware::components::linux::CpuInfo is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; }

    method jclinit() {
        return if $jci_CpuInfo;
        $jci_CpuInfo = True;
        $jsf_CpuInfo__PROCESSOR = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('processor');
        $jsf_CpuInfo__VENDORID = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('vendor_id');
        $jsf_CpuInfo__CPUFAMILY = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('cpu family');
        $jsf_CpuInfo__MODEL = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('model');
        $jsf_CpuInfo__MODELNAME = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('model name');
        $jsf_CpuInfo__STEPPING = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('stepping');
        $jsf_CpuInfo__CPUMHZ = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('cpu MHz');
        $jsf_CpuInfo__CACHESIZE = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('cache size');
        $jsf_CpuInfo__FDIVBUG = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('fdiv_bug');
        $jsf_CpuInfo__HLTBUG = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('hlt_bug');
        $jsf_CpuInfo__F00FBUG = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('f00f_bug');
        $jsf_CpuInfo__COMABUG = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('coma_bug');
        $jsf_CpuInfo__FPU = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('fpu');
        $jsf_CpuInfo__FPUEXCEPTION = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('fpu_exception');
        $jsf_CpuInfo__CPUIDLEVEL = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('cache size');
        $jsf_CpuInfo__WP = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('yes');
        $jsf_CpuInfo__FLAGS = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('flags');
        $jsf_CpuInfo__BOGOMIPS = JR.c('org::allbinary::logic::system::hardware::components::linux::CpuInfo').new.jinit_CpuInfo_1('bogomips');
    }
    method jsget_PROCESSOR() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__PROCESSOR }
    method jsget_VENDORID() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__VENDORID }
    method jsget_CPUFAMILY() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__CPUFAMILY }
    method jsget_MODEL() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__MODEL }
    method jsget_MODELNAME() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__MODELNAME }
    method jsget_STEPPING() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__STEPPING }
    method jsget_CPUMHZ() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__CPUMHZ }
    method jsget_CACHESIZE() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__CACHESIZE }
    method jsget_FDIVBUG() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__FDIVBUG }
    method jsget_HLTBUG() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__HLTBUG }
    method jsget_F00FBUG() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__F00FBUG }
    method jsget_COMABUG() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__COMABUG }
    method jsget_FPU() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__FPU }
    method jsget_FPUEXCEPTION() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__FPUEXCEPTION }
    method jsget_CPUIDLEVEL() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__CPUIDLEVEL }
    method jsget_WP() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__WP }
    method jsget_FLAGS() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__FLAGS }
    method jsget_BOGOMIPS() is rw { $jci_CpuInfo or org::allbinary::logic::system::hardware::components::linux::CpuInfo.jclinit; $jsf_CpuInfo__BOGOMIPS }

    method initFields_CpuInfo() {
        self;
    }
    method jinit_CpuInfo_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_CpuInfo();
        $!jf_name = $name;
        self;
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::linux::CpuInfo', org::allbinary::logic::system::hardware::components::linux::CpuInfo);


# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::BaseGameStatistics;
my $jci_GameStatisticsFactory;
my $jsf_GameStatisticsFactory__instance = Any;

class org::allbinary::canvas::GameStatisticsFactory is org::allbinary::canvas::BaseGameStatistics {

    submethod TWEAK() { $jci_GameStatisticsFactory or org::allbinary::canvas::GameStatisticsFactory.jclinit; }

    method jclinit() {
        return if $jci_GameStatisticsFactory;
        $jci_GameStatisticsFactory = True;
        org::allbinary::canvas::BaseGameStatistics.jclinit;
        $jsf_GameStatisticsFactory__instance = JR.c('org::allbinary::canvas::GameStatisticsFactory').new.jinit_GameStatisticsFactory_0();
    }
    method jsget_instance() is rw { $jci_GameStatisticsFactory or org::allbinary::canvas::GameStatisticsFactory.jclinit; $jsf_GameStatisticsFactory__instance }

    method initFields_GameStatisticsFactory() {
        self;
    }

    method jinit_GameStatisticsFactory_0() {
        self.jinit_BaseGameStatistics_0();
        self.initFields_GameStatisticsFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameStatisticsFactory or org::allbinary::canvas::GameStatisticsFactory.jclinit;
        return $jsf_GameStatisticsFactory__instance;
    }
    method add_1($string is copy) {
    }
    method toString_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::canvas::GameStatisticsFactory', org::allbinary::canvas::GameStatisticsFactory);


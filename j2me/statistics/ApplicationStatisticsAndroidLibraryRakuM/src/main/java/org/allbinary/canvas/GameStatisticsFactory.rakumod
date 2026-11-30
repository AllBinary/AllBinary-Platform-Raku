# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::AndroidGameStatistics;
my $jci_GameStatisticsFactory;
my $jsf_GameStatisticsFactory__SINGLETON = Any;

class org::allbinary::canvas::GameStatisticsFactory is org::allbinary::canvas::AndroidGameStatistics {
    has $.jf_stringBuffer is rw = Any;

    submethod TWEAK() { $jci_GameStatisticsFactory or org::allbinary::canvas::GameStatisticsFactory.jclinit; }

    method jclinit() {
        return if $jci_GameStatisticsFactory;
        $jci_GameStatisticsFactory = True;
        org::allbinary::canvas::AndroidGameStatistics.jclinit;
        $jsf_GameStatisticsFactory__SINGLETON = JR.c('org::allbinary::canvas::GameStatisticsFactory').new.jinit_GameStatisticsFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_GameStatisticsFactory or org::allbinary::canvas::GameStatisticsFactory.jclinit; $jsf_GameStatisticsFactory__SINGLETON }

    method initFields_GameStatisticsFactory() {
        $!jf_stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        self;
    }

    method jinit_GameStatisticsFactory_0() {
        self.jinit_AndroidGameStatistics_0();
        self.initFields_GameStatisticsFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameStatisticsFactory or org::allbinary::canvas::GameStatisticsFactory.jclinit;
        return $jsf_GameStatisticsFactory__SINGLETON;
    }
    method add_1($string is copy) {
        if (($!jf_stringBuffer.length_0() > 12000)) {
            $!jf_stringBuffer.delete_2(0, $!jf_stringBuffer.length_0());
            $!jf_stringBuffer.append_1('Old Stats Cleared');
        }
        $!jf_stringBuffer.append_1($string);
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.org::allbinary::canvas::AndroidGameStatistics::toString_0()).append_1($!jf_stringBuffer.toString_0()).toString_0();
    }
}


JR.register('org::allbinary::canvas::GameStatisticsFactory', org::allbinary::canvas::GameStatisticsFactory);


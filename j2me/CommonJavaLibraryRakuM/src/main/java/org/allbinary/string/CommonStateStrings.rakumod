# Generated Code Do Not Modify
# package org.allbinary.string
use v6.d;
need JR;
need java::lang::Object;
my $jci_CommonStateStrings;
my $jsf_CommonStateStrings__instance = Any;

class org::allbinary::string::CommonStateStrings is java::lang::Object {
    has $.jf_CONTEXT is rw = Any;
    has $.jf_FINISH is rw = Any;
    has $.jf_CREATE is rw = Any;
    has $.jf_START is rw = Any;
    has $.jf_RESTART is rw = Any;
    has $.jf_RESUME is rw = Any;
    has $.jf_PAUSE is rw = Any;
    has $.jf_STOP is rw = Any;
    has $.jf_DESTROY is rw = Any;
    has $.jf_BIND is rw = Any;
    has $.jf_ON_SAVE_INSTANCE_STATE is rw = Any;
    has $.jf_ON_START_COMMAND is rw = Any;

    submethod TWEAK() { $jci_CommonStateStrings or org::allbinary::string::CommonStateStrings.jclinit; }

    method jclinit() {
        return if $jci_CommonStateStrings;
        $jci_CommonStateStrings = True;
        $jsf_CommonStateStrings__instance = JR.c('org::allbinary::string::CommonStateStrings').new.jinit_CommonStateStrings_0();
    }
    method jsget_instance() is rw { $jci_CommonStateStrings or org::allbinary::string::CommonStateStrings.jclinit; $jsf_CommonStateStrings__instance }

    method initFields_CommonStateStrings() {
        $!jf_CONTEXT = 'Context: ';
        $!jf_FINISH = 'finish';
        $!jf_CREATE = 'onCreate';
        $!jf_START = 'onStart';
        $!jf_RESTART = 'onRestart';
        $!jf_RESUME = 'onResume';
        $!jf_PAUSE = 'onPause';
        $!jf_STOP = 'onStop';
        $!jf_DESTROY = 'onDestroy';
        $!jf_BIND = 'onBind';
        $!jf_ON_SAVE_INSTANCE_STATE = 'onSaveInstanceState';
        $!jf_ON_START_COMMAND = 'onStartCommand';
        self;
    }

    method jinit_CommonStateStrings_0() {
        self.jinit_Object_0();
        self.initFields_CommonStateStrings();
        self;
    }
    method getInstance_0() {
        $jci_CommonStateStrings or org::allbinary::string::CommonStateStrings.jclinit;
        return $jsf_CommonStateStrings__instance;
    }
}


JR.register('org::allbinary::string::CommonStateStrings', org::allbinary::string::CommonStateStrings);


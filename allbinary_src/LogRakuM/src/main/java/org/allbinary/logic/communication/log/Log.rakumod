# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_Log;

class org::allbinary::logic::communication::log::Log is java::lang::Object {
    has $.jf_logFormatUtil is rw = Any;
    has $.jf_specialMessage is rw = Any;
    has $.jf_anyType is rw = Any;
    has $.jf_functionName is rw = Any;
    has $.jf_exception is rw = Any;

    submethod TWEAK() { $jci_Log or org::allbinary::logic::communication::log::Log.jclinit; }

    method jclinit() {
        return if $jci_Log;
        $jci_Log = True;
    }

    method initFields_Log() {
        $!jf_logFormatUtil = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0();
        self;
    }
    method jinit_Log_4($specialMessage is copy, $anyType is copy, $functionName is copy, $exception is copy) {
        self.jinit_Object_0();
        self.initFields_Log();
        $!jf_specialMessage = $specialMessage;
        $!jf_anyType = $anyType;
        $!jf_functionName = $functionName;
        $!jf_exception = $exception;
        self;
    }
    method getSpecialMessage_0() {
        return $!jf_specialMessage;
    }
    method getObject_0() {
        return $!jf_anyType;
    }
    method getFunctionName_0() {
        return $!jf_functionName;
    }
    method getThrowable_0() {
        return $!jf_exception;
    }
    method toString_0() {
        my $className = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EMPTY;
        my $clazz = JR.getClass($!jf_anyType);
        if ((($clazz.getName_0()).defined)) {
            $className = $clazz.getName_0();
        }
        return $!jf_logFormatUtil.get_4($className, $!jf_functionName, $!jf_specialMessage, $!jf_exception);
    }
}


JR.register('org::allbinary::logic::communication::log::Log', org::allbinary::logic::communication::log::Log);


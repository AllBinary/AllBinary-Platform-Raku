# Generated Code Do Not Modify
# package org.allbinary.logic.java.exception
use v6.d;
need JR;
need java::lang::Object;
my $jci_ExceptionUtil;
my $jsf_ExceptionUtil__instance = Any;

class org::allbinary::logic::java::exception::ExceptionUtil is java::lang::Object {
    has $.jf_PRETEND_EXCEPTION is rw = Any;
    has $.jf_NONE is rw = Any;

    submethod TWEAK() { $jci_ExceptionUtil or org::allbinary::logic::java::exception::ExceptionUtil.jclinit; }

    method jclinit() {
        return if $jci_ExceptionUtil;
        $jci_ExceptionUtil = True;
        $jsf_ExceptionUtil__instance = JR.c('org::allbinary::logic::java::exception::ExceptionUtil').new.jinit_ExceptionUtil_0();
    }
    method jsget_instance() is rw { $jci_ExceptionUtil or org::allbinary::logic::java::exception::ExceptionUtil.jclinit; $jsf_ExceptionUtil__instance }

    method initFields_ExceptionUtil() {
        $!jf_PRETEND_EXCEPTION = JR.c('java::lang::Exception').new.jinit_Exception_1('Not Really An Exception');
        $!jf_NONE = 'No Stack Trace';
        self;
    }
    method getInstance_0() {
        $jci_ExceptionUtil or org::allbinary::logic::java::exception::ExceptionUtil.jclinit;
        return $jsf_ExceptionUtil__instance;
    }
    method jinit_ExceptionUtil_0() {
        self.jinit_Object_0();
        self.initFields_ExceptionUtil();
        self;
    }
    method getStackTrace_1($e is copy) {
        my $bs = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_0();
        $e.printStackTrace_0();
        my $output = $bs.toString_0();
        if ((($output).defined)) {
            return JR.newString($output);
        }
        return $!jf_NONE;
    }
}


JR.register('org::allbinary::logic::java::exception::ExceptionUtil', org::allbinary::logic::java::exception::ExceptionUtil);


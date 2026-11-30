# Generated Code Do Not Modify
# package org.allbinary.logic
use v6.d;
need JR;
need java::lang::Object;
my $jci_PropertyInitUtil;
my $jsf_PropertyInitUtil__instance = Any;

class org::allbinary::logic::PropertyInitUtil is java::lang::Object {

    submethod TWEAK() { $jci_PropertyInitUtil or org::allbinary::logic::PropertyInitUtil.jclinit; }

    method jclinit() {
        return if $jci_PropertyInitUtil;
        $jci_PropertyInitUtil = True;
        $jsf_PropertyInitUtil__instance = JR.c('org::allbinary::logic::PropertyInitUtil').new.jinit_PropertyInitUtil_0();
    }
    method jsget_instance() is rw { $jci_PropertyInitUtil or org::allbinary::logic::PropertyInitUtil.jclinit; $jsf_PropertyInitUtil__instance }

    method initFields_PropertyInitUtil() {
        self;
    }

    method jinit_PropertyInitUtil_0() {
        self.jinit_Object_0();
        self.initFields_PropertyInitUtil();
        self;
    }
    method getInstance_1($value is copy) {
        $jci_PropertyInitUtil or org::allbinary::logic::PropertyInitUtil.jclinit;
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('PropertyInitUtil: ').appendint_1($value).toString_0(), $logUtil, $commonStrings.jf_CONSTRUCTOR);
        return $jsf_PropertyInitUtil__instance;
    }
}


JR.register('org::allbinary::logic::PropertyInitUtil', org::allbinary::logic::PropertyInitUtil);


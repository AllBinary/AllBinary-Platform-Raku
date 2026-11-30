# Generated Code Do Not Modify
# package org.allbinary.content
use v6.d;
need JR;
need java::lang::Object;
my $jci_NotificationUtil;
my $jsf_NotificationUtil__SINGLETON = Any;

class org::allbinary::content::NotificationUtil is java::lang::Object {

    submethod TWEAK() { $jci_NotificationUtil or org::allbinary::content::NotificationUtil.jclinit; }

    method jclinit() {
        return if $jci_NotificationUtil;
        $jci_NotificationUtil = True;
        $jsf_NotificationUtil__SINGLETON = JR.c('org::allbinary::content::NotificationUtil').new.jinit_NotificationUtil_0();
    }
    method jsget_SINGLETON() is rw { $jci_NotificationUtil or org::allbinary::content::NotificationUtil.jclinit; $jsf_NotificationUtil__SINGLETON }

    method initFields_NotificationUtil() {
        self;
    }

    method jinit_NotificationUtil_0() {
        self.jinit_Object_0();
        self.initFields_NotificationUtil();
        self;
    }
    method getInstance_0() {
        $jci_NotificationUtil or org::allbinary::content::NotificationUtil.jclinit;
        return $jsf_NotificationUtil__SINGLETON;
    }
    method notify_3($command is copy, $resource is copy, $message is copy) {
    }
}


JR.register('org::allbinary::content::NotificationUtil', org::allbinary::content::NotificationUtil);


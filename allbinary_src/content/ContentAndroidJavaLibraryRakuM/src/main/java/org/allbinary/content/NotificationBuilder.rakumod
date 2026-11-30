# Generated Code Do Not Modify
# package org.allbinary.content
use v6.d;
need JR;
need java::lang::Object;
my $jci_NotificationBuilder;
my $jsf_NotificationBuilder__NULL_NOTIFICATION_BUILDER = Any;

class org::allbinary::content::NotificationBuilder is java::lang::Object {

    submethod TWEAK() { $jci_NotificationBuilder or org::allbinary::content::NotificationBuilder.jclinit; }

    method jclinit() {
        return if $jci_NotificationBuilder;
        $jci_NotificationBuilder = True;
        $jsf_NotificationBuilder__NULL_NOTIFICATION_BUILDER = JR.c('org::allbinary::content::NotificationBuilder').new.jinit_NotificationBuilder_0();
    }
    method jsget_NULL_NOTIFICATION_BUILDER() is rw { $jci_NotificationBuilder or org::allbinary::content::NotificationBuilder.jclinit; $jsf_NotificationBuilder__NULL_NOTIFICATION_BUILDER }

    method initFields_NotificationBuilder() {
        self;
    }

    method jinit_NotificationBuilder_0() {
        self.jinit_Object_0();
        self.initFields_NotificationBuilder();
        self;
    }
    method build_5($context is copy, $command is copy, $message is copy, $integer is copy, $pendingIntent is copy) {
        return JR.c('org::allbinary::android::NullParcelable').jsget_NULL_PARCELABLE;
    }
}


JR.register('org::allbinary::content::NotificationBuilder', org::allbinary::content::NotificationBuilder);


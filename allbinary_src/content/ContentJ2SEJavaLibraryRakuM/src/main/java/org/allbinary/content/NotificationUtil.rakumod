# Generated Code Do Not Modify
# package org.allbinary.content
use v6.d;
need JR;
need java::lang::Object;
my $jci_NotificationUtil;
my $jsf_NotificationUtil__SINGLETON = Any;

class org::allbinary::content::NotificationUtil is java::lang::Object {
    has $.jf_notificationManager is rw = Any;

    submethod TWEAK() { $jci_NotificationUtil or org::allbinary::content::NotificationUtil.jclinit; }

    method jclinit() {
        return if $jci_NotificationUtil;
        $jci_NotificationUtil = True;
        $jsf_NotificationUtil__SINGLETON = JR.c('org::allbinary::content::NotificationUtil').new.jinit_NotificationUtil_0();
    }
    method jsget_SINGLETON() is rw { $jci_NotificationUtil or org::allbinary::content::NotificationUtil.jclinit; $jsf_NotificationUtil__SINGLETON }

    method initFields_NotificationUtil() {
        $!jf_notificationManager = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getContext_0().getSystemService_1(JR.c('org::allbinary::content::Context').jsget_NOTIFICATION_SERVICE);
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
        my $context = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getContext_0();
        my $intent = JR.c('org::allbinary::content::CommandUriAction').getInstance_0().getIntent_1($command);
        my $integer = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getResourceId_1($resource);
        my $notification = JR.c('org::allbinary::content::Notification').new.jinit_Notification_3($integer.intValue_0(), $message, JR.c('java::lang::System').currentTimeMillis_0());
        my $pendingIntent = JR.c('org::allbinary::content::PendingIntent').getActivity_4($context, 0, $intent, 0);
        $notification.setLatestEventInfo_4($context, $command.getLabel_0(), $message, $pendingIntent);
        $!jf_notificationManager.notify_2(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1($command), $notification);
    }
}


JR.register('org::allbinary::content::NotificationUtil', org::allbinary::content::NotificationUtil);


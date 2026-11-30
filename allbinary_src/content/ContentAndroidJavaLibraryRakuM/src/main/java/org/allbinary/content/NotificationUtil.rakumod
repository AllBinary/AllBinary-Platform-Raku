# Generated Code Do Not Modify
# package org.allbinary.content
use v6.d;
need JR;
need java::lang::Object;
my $jci_NotificationUtil;
my $jsf_NotificationUtil__SINGLETON = Any;

class org::allbinary::content::NotificationUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_notificationManager is rw = Any;
    has $.jf_notificationBuilder is rw = Any;

    submethod TWEAK() { $jci_NotificationUtil or org::allbinary::content::NotificationUtil.jclinit; }

    method jclinit() {
        return if $jci_NotificationUtil;
        $jci_NotificationUtil = True;
        $jsf_NotificationUtil__SINGLETON = JR.c('org::allbinary::content::NotificationUtil').new.jinit_NotificationUtil_0();
    }
    method jsget_SINGLETON() is rw { $jci_NotificationUtil or org::allbinary::content::NotificationUtil.jclinit; $jsf_NotificationUtil__SINGLETON }

    method initFields_NotificationUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_notificationManager = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getContext_0().getSystemService_1(JR.c('android::content::Context').jsget_NOTIFICATION_SERVICE);
        self;
    }
    method getInstance_0() {
        $jci_NotificationUtil or org::allbinary::content::NotificationUtil.jclinit;
        return $jsf_NotificationUtil__SINGLETON;
    }
    method jinit_NotificationUtil_0() {
        self.jinit_Object_0();
        self.initFields_NotificationUtil();
        my $SDK_VERSION = JR.c('org::allbinary::android::AndroidInfoFactory').getInstance_0().getVersion_0();
        if (($SDK_VERSION > 22)) {
            $!jf_notificationBuilder = JR.c('org::allbinary::content::NotificationBuilderAPI23').new.jinit_NotificationBuilderAPI23_0();
        } else {
            $!jf_notificationBuilder = JR.c('org::allbinary::content::NotificationBuilder').jsget_NULL_NOTIFICATION_BUILDER;
        }
        self;
    }
    method notify_3($command is copy, $resource is copy, $message is copy) {
        my $context = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getContext_0();
        my $intent = JR.c('org::allbinary::content::CommandUriAction').getInstance_0().getIntent_1($command);
        my $integer = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getResourceId_1($resource);
        my $FLAG_IMMUTABLE = JR.shl(1, 26);
        my $SDK_VERSION = JR.c('org::allbinary::android::AndroidInfoFactory').getInstance_0().getVersion_0();
        my $pendingIntent = JR.c('android::app::PendingIntent').getActivity_4($context, 0, $intent, (($SDK_VERSION > 22) ?? $FLAG_IMMUTABLE !! 0));
        if ((!($!jf_notificationBuilder).defined)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_NOT_IMPLEMENTED);
            return;
        }
        $!jf_notificationBuilder.build_5($context, $command, $message, $integer, $pendingIntent);
    }
}


JR.register('org::allbinary::content::NotificationUtil', org::allbinary::content::NotificationUtil);


# Generated Code Do Not Modify
# package org.allbinary.content
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::content::NotificationBuilder;
my $jci_NotificationBuilderAPI23;

class org::allbinary::content::NotificationBuilderAPI23 is org::allbinary::content::NotificationBuilder {

    submethod TWEAK() { $jci_NotificationBuilderAPI23 or org::allbinary::content::NotificationBuilderAPI23.jclinit; }

    method jclinit() {
        return if $jci_NotificationBuilderAPI23;
        $jci_NotificationBuilderAPI23 = True;
        org::allbinary::content::NotificationBuilder.jclinit;
    }

    method initFields_NotificationBuilderAPI23() {
        self;
    }

    method jinit_NotificationBuilderAPI23_0() {
        self.jinit_NotificationBuilder_0();
        self.initFields_NotificationBuilderAPI23();
        self;
    }
    method build_5($context is copy, $command is copy, $message is copy, $integer is copy, $pendingIntent is copy) {
        my $notification = JR.c('android::app::Notification_Builder').new.jinit_Builder_1($context).setSmallIcon_1($integer.intValue_0()).setTicker_1($message).setWhen_1(JR.c('java::lang::System').currentTimeMillis_0()).setContentTitle_1($command.getLabel_0()).setContentText_1($message).setContentIntent_1($pendingIntent).build_0();
        return $notification;
    }
}


JR.register('org::allbinary::content::NotificationBuilderAPI23', org::allbinary::content::NotificationBuilderAPI23);


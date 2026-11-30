# Generated Code Do Not Modify
# package org.allbinary.android
use v6.d;
need JR;
need java::lang::Object;
my $jci_AndroidServicesUtil;
my $jsf_AndroidServicesUtil__instance = Any;

class org::allbinary::android::AndroidServicesUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_resourceUtil is rw = Any;
    has $.jf_SERVICE_LIMIT_MAX is rw = 0;
    has $.jf_IS_SERVICE_RUNNING is rw = Any;
    has $.jf_SERVICE_NOT_FOUND_RUNNING is rw = Any;

    submethod TWEAK() { $jci_AndroidServicesUtil or org::allbinary::android::AndroidServicesUtil.jclinit; }

    method jclinit() {
        return if $jci_AndroidServicesUtil;
        $jci_AndroidServicesUtil = True;
        $jsf_AndroidServicesUtil__instance = JR.c('org::allbinary::android::AndroidServicesUtil').new.jinit_AndroidServicesUtil_0();
    }
    method jsget_instance() is rw { $jci_AndroidServicesUtil or org::allbinary::android::AndroidServicesUtil.jclinit; $jsf_AndroidServicesUtil__instance }

    method initFields_AndroidServicesUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_resourceUtil = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0();
        $!jf_SERVICE_LIMIT_MAX = 1000;
        $!jf_IS_SERVICE_RUNNING = 'isServiceRunning';
        $!jf_SERVICE_NOT_FOUND_RUNNING = 'Service not found Running: ';
        self;
    }

    method jinit_AndroidServicesUtil_0() {
        self.jinit_Object_0();
        self.initFields_AndroidServicesUtil();
        self;
    }
    method getInstance_0() {
        $jci_AndroidServicesUtil or org::allbinary::android::AndroidServicesUtil.jclinit;
        return $jsf_AndroidServicesUtil__instance;
    }
    method isServiceRunning_1($name is copy) {
        my $activityManager = $!jf_resourceUtil.getContext_0().getSystemService_1(JR.c('android::content::Context').jsget_ACTIVITY_SERVICE);
        my $runningServicesList = $activityManager.getRunningServices_1($!jf_SERVICE_LIMIT_MAX);
        my $runningServiceInfo = Any;
        my $serviceComponent = Any;
        my $serviceName = Any;
        my $size = $runningServicesList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $runningServiceInfo = $runningServicesList.get_1($index);
            $serviceComponent = $runningServiceInfo.jf_service;
            $serviceName = $serviceComponent.toString_0();
            if (($serviceName.indexOf_1($name) >= 0)) {
                return True;
            }
        }
        }
        $!jf_logUtil.putF_3((JR.s($!jf_SERVICE_NOT_FOUND_RUNNING) ~ JR.s($name)), self, $!jf_IS_SERVICE_RUNNING);
        return False;
    }
}


JR.register('org::allbinary::android::AndroidServicesUtil', org::allbinary::android::AndroidServicesUtil);


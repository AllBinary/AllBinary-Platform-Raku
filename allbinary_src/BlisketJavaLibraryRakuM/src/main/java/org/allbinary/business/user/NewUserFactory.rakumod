# Generated Code Do Not Modify
# package org.allbinary.business.user
use v6.d;
need JR;
need java::lang::Object;
my $jci_NewUserFactory;

class org::allbinary::business::user::NewUserFactory is java::lang::Object {

    submethod TWEAK() { $jci_NewUserFactory or org::allbinary::business::user::NewUserFactory.jclinit; }

    method jclinit() {
        return if $jci_NewUserFactory;
        $jci_NewUserFactory = True;
    }

    method initFields_NewUserFactory() {
        self;
    }
    method jinit_NewUserFactory_0() {
        self.jinit_Object_0();
        self.initFields_NewUserFactory();
        self;
    }
    method getInstance_0() {
        $jci_NewUserFactory or org::allbinary::business::user::NewUserFactory.jclinit;
        return JR.c('org::allbinary::business::user::modules::User').new.jinit_User_0();
    }
    method getInstance_1($transformInfoInterface is copy) {
        $jci_NewUserFactory or org::allbinary::business::user::NewUserFactory.jclinit;
        my $httpTransformInfoInterface = $transformInfoInterface;
        my $httpServletRequest = $httpTransformInfoInterface.getPageContext_0().getRequest_0();
        my $hashMap = JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($httpServletRequest).toHashMap_0();
        my $role = $httpTransformInfoInterface.getPropertiesHashMap_0().get_1(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0());
        $hashMap.put_2(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0(), $role);
        return JR.c('org::allbinary::business::user::CreateUserFactory').getInstance_1($hashMap);
    }
    method getInstance_2($httpServletRequest is copy, $propertiesHashMap is copy) {
        $jci_NewUserFactory or org::allbinary::business::user::NewUserFactory.jclinit;
        if ((($propertiesHashMap).defined)) {
            my $requestHashMap = JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($httpServletRequest).toHashMap_0();
            my $roleString = $propertiesHashMap.get_1(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0());
            $requestHashMap.put_2(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0(), $roleString);
            return JR.c('org::allbinary::business::user::CreateUserFactory').getInstance_1($requestHashMap);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Null HashMap'));
        }
    }
}


JR.register('org::allbinary::business::user::NewUserFactory', org::allbinary::business::user::NewUserFactory);


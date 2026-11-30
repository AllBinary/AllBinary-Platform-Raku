# Generated Code Do Not Modify
# package org.allbinary.logic.java.proxy
use v6.d;
need JR;
need java::lang::Object;
need java::lang::reflect::InvocationHandler;
my $jci_InterfaceCastProxy;

class org::allbinary::logic::java::proxy::InterfaceCastProxy is java::lang::Object does java::lang::reflect::InvocationHandler {
    has $.jf_anyType is rw = Any;

    submethod TWEAK() { $jci_InterfaceCastProxy or org::allbinary::logic::java::proxy::InterfaceCastProxy.jclinit; }

    method jclinit() {
        return if $jci_InterfaceCastProxy;
        $jci_InterfaceCastProxy = True;
    }

    method initFields_InterfaceCastProxy() {
        self;
    }
    method jinit_InterfaceCastProxy_1($anyType is copy) {
        self.jinit_Object_0();
        self.initFields_InterfaceCastProxy();
        $!jf_anyType = $anyType;
        self;
    }
    method newInstance_1($anyType is copy) {
        $jci_InterfaceCastProxy or org::allbinary::logic::java::proxy::InterfaceCastProxy.jclinit;
        return JR.c('java::lang::reflect::Proxy').newProxyInstance_3(JR.getClass($anyType).getClassLoader_0(), JR.getClass($anyType).getInterfaces_0(), JR.c('org::allbinary::logic::java::proxy::InterfaceCastProxy').new.jinit_InterfaceCastProxy_1($anyType));
    }
    method invoke_3($proxyObject is copy, $proxyMethod is copy, $proxyArgs is copy) {
        my $methodName = $proxyMethod.getName_0();
        my $realMethod = JR.getClass($!jf_anyType).getMethod_2($methodName, $proxyMethod.getParameterTypes_0());
        if ((!$realMethod.isAccessible_0())) {
            $realMethod.setAccessible_1(True);
        }
        return $proxyMethod.invoke_2($!jf_anyType, $proxyArgs);
    }
}


JR.register('org::allbinary::logic::java::proxy::InterfaceCastProxy', org::allbinary::logic::java::proxy::InterfaceCastProxy);


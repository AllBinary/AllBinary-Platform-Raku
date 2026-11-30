# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogConfigTypeFactory;
my $jsf_LogConfigTypeFactory__instance = Any;

class org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory is java::lang::Object {
    has $.jf_NO_DESCRIPTION is rw = Any;
    has $.jf_AUTHENTICATION is rw = Any;
    has $.jf_AUTHENTICATIONERROR is rw = Any;
    has $.jf_CATEGORY is rw = Any;
    has $.jf_CATEGORYERROR is rw = Any;
    has $.jf_CRYPT is rw = Any;
    has $.jf_CRYPTERROR is rw = Any;
    has $.jf_EMAILLOGGING is rw = Any;
    has $.jf_EMAILLOGGINGERROR is rw = Any;
    has $.jf_ENTITYFACTORYERROR is rw = Any;
    has $.jf_NETBEANS_MODULE is rw = Any;
    has $.jf_NETBEANS_MODULE_ERROR is rw = Any;
    has $.jf_FACTORYERROR is rw = Any;
    has $.jf_FILE is rw = Any;
    has $.jf_FILEERROR is rw = Any;
    has $.jf_HTTP is rw = Any;
    has $.jf_HTTPERROR is rw = Any;
    has $.jf_HTTPREQUEST is rw = Any;
    has $.jf_HTTPREQUESTERROR is rw = Any;
    has $.jf_IDLOGGING is rw = Any;
    has $.jf_JSPEXTRAOUTPUT is rw = Any;
    has $.jf_JSPTAGEXTRAOUTPUT is rw = Any;
    has $.jf_JSPTAG is rw = Any;
    has $.jf_JSPTAGERROR is rw = Any;
    has $.jf_LICENSING is rw = Any;
    has $.jf_LICENSINGERROR is rw = Any;
    has $.jf_LOADER is rw = Any;
    has $.jf_LOADERERROR is rw = Any;
    has $.jf_OS is rw = Any;
    has $.jf_OSERROR is rw = Any;
    has $.jf_PAYMENT is rw = Any;
    has $.jf_PAYMENTERROR is rw = Any;
    has $.jf_PRELOADER is rw = Any;
    has $.jf_PRELOADERERROR is rw = Any;
    has $.jf_PRODUCTSEARCHLOGGING is rw = Any;
    has $.jf_PRODUCTSEARCHLOGGINGERROR is rw = Any;
    has $.jf_SERVLET is rw = Any;
    has $.jf_SERVLETERROR is rw = Any;
    has $.jf_SHIPPINGERROR is rw = Any;
    has $.jf_SQLLOGGINGERROR is rw = Any;
    has $.jf_SQLLOGGING is rw = Any;
    has $.jf_SQLTAGS is rw = Any;
    has $.jf_SQLTAGSERROR is rw = Any;
    has $.jf_STYLE is rw = Any;
    has $.jf_STYLEERROR is rw = Any;
    has $.jf_TAGHELPER is rw = Any;
    has $.jf_TAGHELPERERROR is rw = Any;
    has $.jf_TAGHELPERFACTORY is rw = Any;
    has $.jf_TAGHELPERFACTORYERROR is rw = Any;
    has $.jf_TAX is rw = Any;
    has $.jf_TAXERROR is rw = Any;
    has $.jf_VALIDATION is rw = Any;
    has $.jf_VALIDATIONERROR is rw = Any;
    has $.jf_VIEW is rw = Any;
    has $.jf_VIEWERROR is rw = Any;
    has $.jf_VIEWFACTORYERROR is rw = Any;
    has $.jf_WORKFLOW is rw = Any;
    has $.jf_WORKFLOWERROR is rw = Any;
    has $.jf_XMLLOGGING is rw = Any;
    has $.jf_XMLLOGGINGERROR is rw = Any;
    has $.jf_XSLLOGGING is rw = Any;
    has $.jf_XSLLOGGINGERROR is rw = Any;
    has $.jf_REPLACE is rw = Any;
    has $.jf_REPLACE_INFO is rw = Any;
    has $.jf_REPLACEERROR is rw = Any;
    has $.jf_SQLLOGGINGPOOL is rw = Any;
    has $.jf_SQLLOGGINGPOOLERROR is rw = Any;
    has $.jf_STATICPAGEGENERATIONLOGGING is rw = Any;
    has $.jf_STATICPAGEGENERATIONLOGGINGERROR is rw = Any;

    submethod TWEAK() { $jci_LogConfigTypeFactory or org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_LogConfigTypeFactory;
        $jci_LogConfigTypeFactory = True;
        $jsf_LogConfigTypeFactory__instance = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').new.jinit_LogConfigTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_LogConfigTypeFactory or org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory.jclinit; $jsf_LogConfigTypeFactory__instance }

    method initFields_LogConfigTypeFactory() {
        $!jf_NO_DESCRIPTION = 'No Description';
        $!jf_AUTHENTICATION = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Authentication', $!jf_NO_DESCRIPTION);
        $!jf_AUTHENTICATIONERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Authentication Error', $!jf_NO_DESCRIPTION);
        $!jf_CATEGORY = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Category', $!jf_NO_DESCRIPTION);
        $!jf_CATEGORYERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Category Error', $!jf_NO_DESCRIPTION);
        $!jf_CRYPT = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Crypt', $!jf_NO_DESCRIPTION);
        $!jf_CRYPTERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Crypt Error', $!jf_NO_DESCRIPTION);
        $!jf_EMAILLOGGING = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Email', $!jf_NO_DESCRIPTION);
        $!jf_EMAILLOGGINGERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Email Error', $!jf_NO_DESCRIPTION);
        $!jf_ENTITYFACTORYERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Entity Factory Error', $!jf_NO_DESCRIPTION);
        $!jf_NETBEANS_MODULE = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('NetBeans Module', $!jf_NO_DESCRIPTION);
        $!jf_NETBEANS_MODULE_ERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('NetBeans Module Error', $!jf_NO_DESCRIPTION);
        $!jf_FACTORYERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('General Factory Error', $!jf_NO_DESCRIPTION);
        $!jf_FILE = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('File', $!jf_NO_DESCRIPTION);
        $!jf_FILEERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('File Error', $!jf_NO_DESCRIPTION);
        $!jf_HTTP = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('HTTP', $!jf_NO_DESCRIPTION);
        $!jf_HTTPERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('HTTP Error', $!jf_NO_DESCRIPTION);
        $!jf_HTTPREQUEST = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Http Request', $!jf_NO_DESCRIPTION);
        $!jf_HTTPREQUESTERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Http Request Error', $!jf_NO_DESCRIPTION);
        $!jf_IDLOGGING = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('ID Logging', $!jf_NO_DESCRIPTION);
        $!jf_JSPEXTRAOUTPUT = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('JSP Extra Output', $!jf_NO_DESCRIPTION);
        $!jf_JSPTAGEXTRAOUTPUT = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('JSP Tag Extra Output', $!jf_NO_DESCRIPTION);
        $!jf_JSPTAG = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('JSP Tag', $!jf_NO_DESCRIPTION);
        $!jf_JSPTAGERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('JSP Tag Error', $!jf_NO_DESCRIPTION);
        $!jf_LICENSING = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Licensing', $!jf_NO_DESCRIPTION);
        $!jf_LICENSINGERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Licensing Error', $!jf_NO_DESCRIPTION);
        $!jf_LOADER = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Loader', $!jf_NO_DESCRIPTION);
        $!jf_LOADERERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Loader Error', $!jf_NO_DESCRIPTION);
        $!jf_OS = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('OS', $!jf_NO_DESCRIPTION);
        $!jf_OSERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('OS Error', $!jf_NO_DESCRIPTION);
        $!jf_PAYMENT = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Payment', $!jf_NO_DESCRIPTION);
        $!jf_PAYMENTERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Payment Error', $!jf_NO_DESCRIPTION);
        $!jf_PRELOADER = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('PreLoader', $!jf_NO_DESCRIPTION);
        $!jf_PRELOADERERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('PreLoader Error', $!jf_NO_DESCRIPTION);
        $!jf_PRODUCTSEARCHLOGGING = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Product Search Logging', $!jf_NO_DESCRIPTION);
        $!jf_PRODUCTSEARCHLOGGINGERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Product Search Logging Error', $!jf_NO_DESCRIPTION);
        $!jf_SERVLET = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Servlet', $!jf_NO_DESCRIPTION);
        $!jf_SERVLETERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Servlet Error', $!jf_NO_DESCRIPTION);
        $!jf_SHIPPINGERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Shipping Error', $!jf_NO_DESCRIPTION);
        $!jf_SQLLOGGINGERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('SQL Error', $!jf_NO_DESCRIPTION);
        $!jf_SQLLOGGING = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('SQL Logging', $!jf_NO_DESCRIPTION);
        $!jf_SQLTAGS = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('SQL Tag Logging', $!jf_NO_DESCRIPTION);
        $!jf_SQLTAGSERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('SQL Tag Error', $!jf_NO_DESCRIPTION);
        $!jf_STYLE = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Style', $!jf_NO_DESCRIPTION);
        $!jf_STYLEERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Style Error', $!jf_NO_DESCRIPTION);
        $!jf_TAGHELPER = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Tag Helper', $!jf_NO_DESCRIPTION);
        $!jf_TAGHELPERERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Tag Helper Error', $!jf_NO_DESCRIPTION);
        $!jf_TAGHELPERFACTORY = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Tag Helper Factory', $!jf_NO_DESCRIPTION);
        $!jf_TAGHELPERFACTORYERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Tag Helper Factory Error', $!jf_NO_DESCRIPTION);
        $!jf_TAX = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Tax', $!jf_NO_DESCRIPTION);
        $!jf_TAXERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Tax Error', $!jf_NO_DESCRIPTION);
        $!jf_VALIDATION = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Validation', $!jf_NO_DESCRIPTION);
        $!jf_VALIDATIONERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Validation Error', $!jf_NO_DESCRIPTION);
        $!jf_VIEW = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('View', $!jf_NO_DESCRIPTION);
        $!jf_VIEWERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('View Error', $!jf_NO_DESCRIPTION);
        $!jf_VIEWFACTORYERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('View Factory Error', $!jf_NO_DESCRIPTION);
        $!jf_WORKFLOW = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Workflow', $!jf_NO_DESCRIPTION);
        $!jf_WORKFLOWERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Workflow Error', $!jf_NO_DESCRIPTION);
        $!jf_XMLLOGGING = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('XML Logging', $!jf_NO_DESCRIPTION);
        $!jf_XMLLOGGINGERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('XML Logging Error', $!jf_NO_DESCRIPTION);
        $!jf_XSLLOGGING = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('XSL Logging', $!jf_NO_DESCRIPTION);
        $!jf_XSLLOGGINGERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('XSL Logging Error', $!jf_NO_DESCRIPTION);
        $!jf_REPLACE = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Replace', $!jf_NO_DESCRIPTION);
        $!jf_REPLACE_INFO = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Replace Info', $!jf_NO_DESCRIPTION);
        $!jf_REPLACEERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Replace Error', $!jf_NO_DESCRIPTION);
        $!jf_SQLLOGGINGPOOL = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('SQL Pool', $!jf_NO_DESCRIPTION);
        $!jf_SQLLOGGINGPOOLERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('SQL Pool Error', $!jf_NO_DESCRIPTION);
        $!jf_STATICPAGEGENERATIONLOGGING = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Static Page Generation Logging', $!jf_NO_DESCRIPTION);
        $!jf_STATICPAGEGENERATIONLOGGINGERROR = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigType').new.jinit_LogConfigType_2('Static Page Generation Logging Error', $!jf_NO_DESCRIPTION);
        self;
    }
    method getInstance_0() {
        $jci_LogConfigTypeFactory or org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory.jclinit;
        return $jsf_LogConfigTypeFactory__instance;
    }
    method jinit_LogConfigTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_LogConfigTypeFactory();
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('FreeBlisket', self, JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_CONSTRUCTOR);
        self;
    }
}


JR.register('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory', org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory);


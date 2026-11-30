# Generated Code Do Not Modify
# package org.allbinary.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LOGGING;
my $jsf_LOGGING__logging = Any;
my $jsf_LOGGING__GRAPHICSPAINT = Any;
my $jsf_LOGGING__GRAPHICSCREATION = Any;
my $jsf_LOGGING__GRAPHICSDELETION = Any;
my $jsf_LOGGING__LOADINGERROR = Any;
my $jsf_LOGGING__MENUEVENT = Any;
my $jsf_LOGGING__MOUSEEVENT = Any;
my $jsf_LOGGING__KEYEVENT = Any;
my $jsf_LOGGING__ACTIONEVENT = Any;
my $jsf_LOGGING__ADJUSTMENTEVENT = Any;
my $jsf_LOGGING__COMPONENTEVENT = Any;
my $jsf_LOGGING__CONTAINEREVENT = Any;
my $jsf_LOGGING__FOCUSEVENT = Any;
my $jsf_LOGGING__HIERARCHYEVENT = Any;
my $jsf_LOGGING__INPUTEVENT = Any;
my $jsf_LOGGING__INVOCATIONEVENT = Any;
my $jsf_LOGGING__ITEMEVENT = Any;
my $jsf_LOGGING__PAINTEVENT = Any;
my $jsf_LOGGING__TEXTEVENT = Any;
my $jsf_LOGGING__WINDOWEVENT = Any;

class org::allbinary::log::LOGGING is java::lang::Object {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; }

    method jclinit() {
        return if $jci_LOGGING;
        $jci_LOGGING = True;
        $jsf_LOGGING__logging = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $jsf_LOGGING__GRAPHICSPAINT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Graphics Paint');
        $jsf_LOGGING__GRAPHICSCREATION = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Graphics Creation');
        $jsf_LOGGING__GRAPHICSDELETION = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Graphics Deletion');
        $jsf_LOGGING__LOADINGERROR = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Loading Error');
        $jsf_LOGGING__MENUEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Menu Action Event');
        $jsf_LOGGING__MOUSEEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Mouse Action Event');
        $jsf_LOGGING__KEYEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Keyboard Action Event');
        $jsf_LOGGING__ACTIONEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Action Event');
        $jsf_LOGGING__ADJUSTMENTEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Adjustment Action Event');
        $jsf_LOGGING__COMPONENTEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Component Action Event');
        $jsf_LOGGING__CONTAINEREVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Container Action Event');
        $jsf_LOGGING__FOCUSEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Focus Action Event');
        $jsf_LOGGING__HIERARCHYEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Hierarchy Action Event');
        $jsf_LOGGING__INPUTEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Input Action Event');
        $jsf_LOGGING__INVOCATIONEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Invocation Action Event');
        $jsf_LOGGING__ITEMEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Item Action Event');
        $jsf_LOGGING__PAINTEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Paint Action Event');
        $jsf_LOGGING__TEXTEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Text Action Event');
        $jsf_LOGGING__WINDOWEVENT = JR.c('org::allbinary::log::LOGGING').new.jinit_LOGGING_1('Window Action Event');
    }
    method jsget_logging() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__logging }
    method jsget_GRAPHICSPAINT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__GRAPHICSPAINT }
    method jsget_GRAPHICSCREATION() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__GRAPHICSCREATION }
    method jsget_GRAPHICSDELETION() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__GRAPHICSDELETION }
    method jsget_LOADINGERROR() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__LOADINGERROR }
    method jsget_MENUEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__MENUEVENT }
    method jsget_MOUSEEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__MOUSEEVENT }
    method jsget_KEYEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__KEYEVENT }
    method jsget_ACTIONEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__ACTIONEVENT }
    method jsget_ADJUSTMENTEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__ADJUSTMENTEVENT }
    method jsget_COMPONENTEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__COMPONENTEVENT }
    method jsget_CONTAINEREVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__CONTAINEREVENT }
    method jsget_FOCUSEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__FOCUSEVENT }
    method jsget_HIERARCHYEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__HIERARCHYEVENT }
    method jsget_INPUTEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__INPUTEVENT }
    method jsget_INVOCATIONEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__INVOCATIONEVENT }
    method jsget_ITEMEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__ITEMEVENT }
    method jsget_PAINTEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__PAINTEVENT }
    method jsget_TEXTEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__TEXTEVENT }
    method jsget_WINDOWEVENT() is rw { $jci_LOGGING or org::allbinary::log::LOGGING.jclinit; $jsf_LOGGING__WINDOWEVENT }

    method initFields_LOGGING() {
        self;
    }
    method jinit_LOGGING_1($value is copy) {
        self.jinit_Object_0();
        self.initFields_LOGGING();
        $!jf_name = $value;
        $jsf_LOGGING__logging.add_1($value);
        self;
    }
    method contains_1($logType is copy) {
        $jci_LOGGING or org::allbinary::log::LOGGING.jclinit;
        return $jsf_LOGGING__logging.contains_1($logType.toString_0());
    }
    method toString_0() {
        return $!jf_name;
    }
}


JR.register('org::allbinary::log::LOGGING', org::allbinary::log::LOGGING);


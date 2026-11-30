# Generated Code Do Not Modify
# package org.allbinary.string
use v6.d;
need JR;
need java::lang::Object;
my $jci_CommonStrings;
my $jsf_CommonStrings__instance = Any;

class org::allbinary::string::CommonStrings is java::lang::Object {
    has $.jf_EMPTY is rw = Any;
    has $.jf_CREATE_IMAGE is rw = Any;
    has $.jf_PLEASE_WAIT is rw = Any;
    has $.jf_PLEASE_WAIT_FOR_SERVER is rw = Any;
    has $.jf_PERIODS is rw = Any;
    has $.jf_LOADING is rw = Any;
    has $.jf_CONSTRUCTOR is rw = Any;
    has $.jf_START is rw = Any;
    has $.jf_END is rw = Any;
    has $.jf_EXCEPTION is rw = Any;
    has $.jf_EXCEPTION_LABEL is rw = Any;
    has $.jf_CLEANUP is rw = Any;
    has $.jf_INIT is rw = Any;
    has $.jf_CLOSE is rw = Any;
    has $.jf_UP is rw = Any;
    has $.jf_DOWN is rw = Any;
    has $.jf_LEFT is rw = Any;
    has $.jf_RIGHT is rw = Any;
    has $.jf_DIRECTION_NAME is rw = Any;
    has $.jf_CREATE is rw = Any;
    has $.jf_REMOVE is rw = Any;
    has $.jf_UPDATE is rw = Any;
    has $.jf_DELETE is rw = Any;
    has $.jf_delete is rw = Any;
    has $.jf_LOAD is rw = Any;
    has $.jf_SAVE is rw = Any;
    has $.jf_ADD is rw = Any;
    has $.jf_DROP is rw = Any;
    has $.jf_INSERT is rw = Any;
    has $.jf_VISIT is rw = Any;
    has $.jf_START_METHOD_NAME is rw = Any;
    has $.jf_END_METHOD_NAME is rw = Any;
    has $.jf_GET is rw = Any;
    has $.jf_PROCESS is rw = Any;
    has $.jf_GET_INSTANCE is rw = Any;
    has $.jf_GET_LIST is rw = Any;
    has $.jf_RUN is rw = Any;
    has $.jf_START_RUNNABLE is rw = Any;
    has $.jf_RUNNING is rw = Any;
    has $.jf_END_RUNNABLE is rw = Any;
    has $.jf_DISABLE is rw = Any;
    has $.jf_ENABLE is rw = Any;
    has $.jf_SUCCESS is rw = Any;
    has $.jf_FAILURE is rw = Any;
    has $.jf_NOT_IMPLEMENTED is rw = Any;
    has $.jf_UNKNOWN is rw = Any;
    has $.jf_ON_EVENT is rw = Any;
    has $.jf_IS_VALID is rw = Any;
    has $.jf_TOSTRING is rw = Any;
    has $.jf_ADD_LISTENER is rw = Any;
    has $.jf_REMOVE_LISTENER is rw = Any;
    has $.jf_SIZE is rw = Any;

    submethod TWEAK() { $jci_CommonStrings or org::allbinary::string::CommonStrings.jclinit; }

    method jclinit() {
        return if $jci_CommonStrings;
        $jci_CommonStrings = True;
        $jsf_CommonStrings__instance = JR.c('org::allbinary::string::CommonStrings').new.jinit_CommonStrings_0();
    }
    method jsget_instance() is rw { $jci_CommonStrings or org::allbinary::string::CommonStrings.jclinit; $jsf_CommonStrings__instance }

    method initFields_CommonStrings() {
        $!jf_EMPTY = 'Empty';
        $!jf_CREATE_IMAGE = 'createImage';
        $!jf_PLEASE_WAIT = 'Please Wait';
        $!jf_PLEASE_WAIT_FOR_SERVER = 'Please Wait Getting Data From Server...';
        $!jf_PERIODS = '...';
        $!jf_LOADING = 'Loading...';
        $!jf_CONSTRUCTOR = 'Constructor';
        $!jf_START = 'Start';
        $!jf_END = 'End';
        $!jf_EXCEPTION = 'Exception';
        $!jf_EXCEPTION_LABEL = 'Exception: ';
        $!jf_CLEANUP = 'cleanup';
        $!jf_INIT = 'init';
        $!jf_CLOSE = 'close';
        $!jf_UP = 'up';
        $!jf_DOWN = 'down';
        $!jf_LEFT = 'left';
        $!jf_RIGHT = 'right';
        $!jf_DIRECTION_NAME = [$!jf_DOWN, $!jf_LEFT, $!jf_RIGHT, $!jf_UP,];
        $!jf_CREATE = 'Create';
        $!jf_REMOVE = 'Remove';
        $!jf_UPDATE = 'Update';
        $!jf_DELETE = 'Delete';
        $!jf_delete = 'delete';
        $!jf_LOAD = 'load';
        $!jf_SAVE = 'save';
        $!jf_ADD = 'Add';
        $!jf_DROP = 'Drop';
        $!jf_INSERT = 'Insert';
        $!jf_VISIT = 'visit';
        $!jf_START_METHOD_NAME = $!jf_START;
        $!jf_END_METHOD_NAME = 'end';
        $!jf_GET = 'get';
        $!jf_PROCESS = 'process';
        $!jf_GET_INSTANCE = 'getInstance';
        $!jf_GET_LIST = 'getList';
        $!jf_RUN = 'run';
        $!jf_START_RUNNABLE = 'Start Runnable';
        $!jf_RUNNING = 'Running';
        $!jf_END_RUNNABLE = 'End Runnable';
        $!jf_DISABLE = 'disable';
        $!jf_ENABLE = 'enable';
        $!jf_SUCCESS = 'Command Success';
        $!jf_FAILURE = 'Command Failed';
        $!jf_NOT_IMPLEMENTED = 'Not Implemented';
        $!jf_UNKNOWN = 'Unknown';
        $!jf_ON_EVENT = 'onEvent';
        $!jf_IS_VALID = 'isValid';
        $!jf_TOSTRING = 'toString';
        $!jf_ADD_LISTENER = 'addListener';
        $!jf_REMOVE_LISTENER = 'removeListener';
        $!jf_SIZE = 'size';
        self;
    }

    method jinit_CommonStrings_0() {
        self.jinit_Object_0();
        self.initFields_CommonStrings();
        self;
    }
    method getInstance_0() {
        $jci_CommonStrings or org::allbinary::string::CommonStrings.jclinit;
        return $jsf_CommonStrings__instance;
    }
}


JR.register('org::allbinary::string::CommonStrings', org::allbinary::string::CommonStrings);


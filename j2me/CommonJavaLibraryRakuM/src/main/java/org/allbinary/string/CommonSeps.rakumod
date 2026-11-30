# Generated Code Do Not Modify
# package org.allbinary.string
use v6.d;
need JR;
need java::lang::Object;
my $jci_CommonSeps;
my $jsf_CommonSeps__instance = Any;

class org::allbinary::string::CommonSeps is java::lang::Object {
    has $.jf_NEW_LINE is rw = Any;
    has $.jf_SEMICOLON is rw = Any;
    has $.jf_EQUALS is rw = Any;
    has $.jf_SPACE is rw = Any;
    has $.jf_COMMA is rw = Any;
    has $.jf_COLON is rw = Any;
    has $.jf_PERIOD is rw = Any;
    has $.jf_UNDERSCORE is rw = Any;
    has $.jf_COLON_SEP is rw = Any;
    has $.jf_COMMA_SEP is rw = Any;
    has $.jf_PARENTHESIS_OPEN is rw = Any;
    has $.jf_PARENTHESIS_CLOSE is rw = Any;
    has $.jf_BRACE_OPEN is rw = Any;
    has $.jf_BRACE_CLOSE is rw = Any;
    has $.jf_BRACKET_OPEN is rw = Any;
    has $.jf_BRACKET_CLOSE is rw = Any;
    has $.jf_DASH is rw = Any;
    has $.jf_PERCENT is rw = Any;
    has $.jf_AMPERSAND is rw = Any;
    has $.jf_FORWARD_SLASH is rw = Any;
    has $.jf_BACK_SLASH is rw = Any;
    has $.jf_QUESTION is rw = Any;
    has $.jf_QUOTE is rw = Any;
    has $.jf_QUOTE_END is rw = Any;
    has $.jf_COMMENT is rw = Any;
    has $.jf_INDENT is rw = Any;

    submethod TWEAK() { $jci_CommonSeps or org::allbinary::string::CommonSeps.jclinit; }

    method jclinit() {
        return if $jci_CommonSeps;
        $jci_CommonSeps = True;
        $jsf_CommonSeps__instance = JR.c('org::allbinary::string::CommonSeps').new.jinit_CommonSeps_0();
    }
    method jsget_instance() is rw { $jci_CommonSeps or org::allbinary::string::CommonSeps.jclinit; $jsf_CommonSeps__instance }

    method initFields_CommonSeps() {
        $!jf_NEW_LINE = "\n";
        $!jf_SEMICOLON = ';';
        $!jf_EQUALS = '=';
        $!jf_SPACE = ' ';
        $!jf_COMMA = ',';
        $!jf_COLON = ':';
        $!jf_PERIOD = '.';
        $!jf_UNDERSCORE = '_';
        $!jf_COLON_SEP = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_COLON).append_1($!jf_SPACE).toString_0();
        $!jf_COMMA_SEP = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_COMMA).append_1($!jf_SPACE).toString_0();
        $!jf_PARENTHESIS_OPEN = '(';
        $!jf_PARENTHESIS_CLOSE = ')';
        $!jf_BRACE_OPEN = '{';
        $!jf_BRACE_CLOSE = '}';
        $!jf_BRACKET_OPEN = '[';
        $!jf_BRACKET_CLOSE = ']';
        $!jf_DASH = '-';
        $!jf_PERCENT = '%';
        $!jf_AMPERSAND = '&';
        $!jf_FORWARD_SLASH = '/';
        $!jf_BACK_SLASH = "\\";
        $!jf_QUESTION = '?';
        $!jf_QUOTE = "\"";
        $!jf_QUOTE_END = "\",";
        $!jf_COMMENT = '//';
        $!jf_INDENT = '    ';
        self;
    }

    method jinit_CommonSeps_0() {
        self.jinit_Object_0();
        self.initFields_CommonSeps();
        self;
    }
    method getInstance_0() {
        $jci_CommonSeps or org::allbinary::string::CommonSeps.jclinit;
        return $jsf_CommonSeps__instance;
    }
}


JR.register('org::allbinary::string::CommonSeps', org::allbinary::string::CommonSeps);


# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBasic;
my $jci_AbSqlTablePresentation;

class org::allbinary::logic::communication::sql::AbSqlTablePresentation is org::allbinary::logic::communication::sql::AbSqlBasic {

    submethod TWEAK() { $jci_AbSqlTablePresentation or org::allbinary::logic::communication::sql::AbSqlTablePresentation.jclinit; }

    method jclinit() {
        return if $jci_AbSqlTablePresentation;
        $jci_AbSqlTablePresentation = True;
        org::allbinary::logic::communication::sql::AbSqlBasic.jclinit;
    }

    method initFields_AbSqlTablePresentation() {
        self;
    }
    method jinit_AbSqlTablePresentation_1($databaseConnectionInfoInterface is copy) {
        self.jinit_AbSqlBasic_1($databaseConnectionInfoInterface);
        self.initFields_AbSqlTablePresentation();
        self;
    }
}


JR.register('org::allbinary::logic::communication::sql::AbSqlTablePresentation', org::allbinary::logic::communication::sql::AbSqlTablePresentation);


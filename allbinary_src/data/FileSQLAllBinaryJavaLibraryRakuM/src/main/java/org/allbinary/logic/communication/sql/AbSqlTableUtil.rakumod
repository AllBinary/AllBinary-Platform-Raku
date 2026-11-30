# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbSqlTableUtil;
my $jsf_AbSqlTableUtil__instance = Any;

class org::allbinary::logic::communication::sql::AbSqlTableUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_EXTENSION is rw = Any;
    has $.jf_END is rw = Any;
    has $.jf_SAVING_BACKUP_PATH is rw = Any;
    has $.jf_FILE_LABEL is rw = Any;
    has $.jf_METHOD_RESTORE_TABLE is rw = Any;
    has $.jf_METHOD_BACKUP_TABLE is rw = Any;
    has $.jf_METHOD_BACKUP_FILE is rw = Any;
    has $.jf_METHOD_GET_OUTPUT_STREAM is rw = Any;
    has $.jf_TABLE_CREATION_SUCCESS is rw = Any;
    has $.jf_DROPPED_SUCCESS is rw = Any;
    has $.jf_SAVING is rw = Any;
    has $.jf_APPENDING is rw = Any;
    has $.jf_TABLE_LABEL is rw = Any;
    has $.jf_BACKUP_SUCCESS is rw = Any;
    has $.jf_ERROR_CREATING is rw = Any;
    has $.jf_TOTAL_LABEL is rw = Any;
    has $.jf_SECTION_LABEL is rw = Any;
    has $.jf_DASH is rw = Any;
    has $.jf_PORTION_RESTORED is rw = Any;
    has $.jf_specialCharArray is rw = Any;
    has $.jf_NEW_LINE is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_sqlStrings is rw = Any;

    submethod TWEAK() { $jci_AbSqlTableUtil or org::allbinary::logic::communication::sql::AbSqlTableUtil.jclinit; }

    method jclinit() {
        return if $jci_AbSqlTableUtil;
        $jci_AbSqlTableUtil = True;
        $jsf_AbSqlTableUtil__instance = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').new.jinit_AbSqlTableUtil_0();
    }
    method jsget_instance() is rw { $jci_AbSqlTableUtil or org::allbinary::logic::communication::sql::AbSqlTableUtil.jclinit; $jsf_AbSqlTableUtil__instance }

    method initFields_AbSqlTableUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_EXTENSION = '.adb';
        $!jf_END = "')\n";
        $!jf_SAVING_BACKUP_PATH = 'Saving Backup: Path: ';
        $!jf_FILE_LABEL = ' File: ';
        $!jf_METHOD_RESTORE_TABLE = 'restoreTable()';
        $!jf_METHOD_BACKUP_TABLE = 'backupTable()';
        $!jf_METHOD_BACKUP_FILE = 'backupFile()';
        $!jf_METHOD_GET_OUTPUT_STREAM = 'getOutputStream()';
        $!jf_TABLE_CREATION_SUCCESS = 'Table Creation Successful: ';
        $!jf_DROPPED_SUCCESS = ' Dropped Successfully';
        $!jf_SAVING = 'Saving: ';
        $!jf_APPENDING = 'Appending: ';
        $!jf_TABLE_LABEL = 'Table: ';
        $!jf_BACKUP_SUCCESS = ' Backup Success';
        $!jf_ERROR_CREATING = 'Error Creating: ';
        $!jf_TOTAL_LABEL = ' Total: ';
        $!jf_SECTION_LABEL = ' Section: ';
        $!jf_DASH = ' - ';
        $!jf_PORTION_RESTORED = ' Portion Restored';
        $!jf_specialCharArray = [10, 12, 13,];
        $!jf_NEW_LINE = "\\n";
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_sqlStrings = JR.c('org::allbinary::logic::communication::sql::SqlStrings').getInstance_0();
        self;
    }

    method jinit_AbSqlTableUtil_0() {
        self.jinit_Object_0();
        self.initFields_AbSqlTableUtil();
        self;
    }
    method getInstance_0() {
        $jci_AbSqlTableUtil or org::allbinary::logic::communication::sql::AbSqlTableUtil.jclinit;
        return $jsf_AbSqlTableUtil__instance;
    }
    method getOutputStream_2($backupPath is copy, $tableName is copy) {
        {
            my $fileName = (JR.s($tableName) ~ JR.s($!jf_EXTENSION));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.s($!jf_SAVING) ~ JR.s($tableName)), self, $!jf_METHOD_GET_OUTPUT_STREAM);
            }
            my $backupFilePath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($backupPath, $fileName);
            my $backupFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($backupFilePath);
            if ($backupFile.exists_0()) {
                self.backupFile_3($backupFilePath, $backupPath, $tableName);
                $backupFile.delete_0();
            }
            $backupFile.createNewFile_0();
            my $outputStream = JR.c('org::allbinary::logic::io::AbFileOutputStream').new.jinit_AbFileOutputStream_1($backupFile);
            return $outputStream;
            CATCH { default {
                my $jcaughtN75106 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75106, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75106;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4('Create File', self, $!jf_METHOD_GET_OUTPUT_STREAM, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN75106);
                }
            } }
        }
    }
    method backupFile_3($path is copy, $backupPath is copy, $tableName is copy) {
        {
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $timeLong = $calendar.getTimeInMillis_0();
            my $time = $timeLong.toString_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $fileName = (JR.s($tableName) ~ JR.s($!jf_EXTENSION));
            $stringBuffer.append_1($backupPath);
            $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
            $stringBuffer.append_1($time);
            my $backupAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_1($stringBuffer.toString_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1($!jf_SAVING_BACKUP_PATH);
                $stringBuffer.append_1($backupAbPath.toFileSystemString_0());
                $stringBuffer.append_1($!jf_FILE_LABEL);
                $stringBuffer.append_1($fileName);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD_BACKUP_FILE);
            }
            JR.c('org::allbinary::logic::io::file::directory::Directory').create_1($backupAbPath);
            my $backupFileBak = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($backupAbPath.toFileSystemString_0());
            $backupFileBak.createNewFile_0();
            JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0().copy_2($path, $backupAbPath);
            return True;
            CATCH { default {
                my $jcaughtN75800 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75800, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75800;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_METHOD_BACKUP_FILE, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN75800);
                }
            } }
        }
    }
    method convertNewLines_1($value is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $index = 0;
        my $lastIndex = 0;
        while (($index < $value.length_0())) {
            $index = $value.indexOf_2($!jf_specialCharArray[0], $lastIndex);
            if (($index != JR.i32(-1))) {
                my $nextLine = $value.substring_2($lastIndex, JR.i32($index - 1));
                $stringBuffer.append_1($nextLine);
                $stringBuffer.append_1($!jf_NEW_LINE);
                $lastIndex = JR.i32($index + 1);
            } else {
                last;
            }
        }
        if (($lastIndex < $value.length_0())) {
            $stringBuffer.append_1($value.substring_2($lastIndex, $value.length_0()));
        }
        return $stringBuffer.toString_0();
    }
    method backupTable_1($abSqlTable is copy) {
        my $tableName = $abSqlTable.getTableName_0();
        {
            my $count = 0;
            my $sqlStatement = (JR.s($!jf_sqlStrings.jf_SELECT_ALL_FROM) ~ JR.s($tableName));
            my $path = (JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_BACKUP_PATH));
            if ((!JR.c('org::allbinary::logic::io::file::directory::Directory').create_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_1($path)))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3((JR.s($!jf_ERROR_CREATING) ~ JR.s($path)), self, $!jf_METHOD_BACKUP_TABLE);
                }
            }
            my $rset = $abSqlTable.executeSQLStatement_1($sqlStatement);
            my $rsmd = $rset.getMetaData_0();
            my $colNum = $rsmd.getColumnCount_0();
            my $QUERY_START = JR.c('java::lang::StringBuilder').new.jinit_StringBuilder_0().append_1($!jf_sqlStrings.jf_INSERT_INTO).append_1($tableName).append_1($!jf_sqlStrings.jf_VALUES).toString_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $outputStream = self.getOutputStream_2($path, $tableName);
            while ($rset.next_0()) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1($QUERY_START);
                {
                    my $i = 1;
                    loop (; ($i < $colNum); JR.inc('INT', $i, 1)) {
                    my $value = $rset.getString_1($i);
                    $stringBuffer.append_1(self.convertNewLines_1($value));
                    $stringBuffer.append_1($!jf_sqlStrings.jf_SINGLE_QUOTE_COMMA_SEP);
                }
                }
                $stringBuffer.append_1($rset.getString_1($colNum));
                $stringBuffer.append_1($!jf_END);
                my $sqlStatementLine = $stringBuffer.toString_0();
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3((JR.s($!jf_APPENDING) ~ JR.s($sqlStatementLine)), self, $!jf_METHOD_BACKUP_TABLE);
                }
                $outputStream.write_1($sqlStatementLine.getBytes_0());
            }
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($outputStream);
            return (JR.s((JR.s($!jf_TABLE_LABEL) ~ JR.s($tableName))) ~ JR.s($!jf_BACKUP_SUCCESS));
            CATCH { default {
                my $jcaughtN77578 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77578, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77578;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4("Backup Table Failed\nSQL Statement", self, $!jf_METHOD_BACKUP_TABLE, $e);
            }
            return (JR.s((JR.s($!jf_TABLE_LABEL) ~ JR.s($tableName))) ~ JR.s(' Backup Failed'));
                } else {
                    JR.throw($jcaughtN77578);
                }
            } }
        }
    }
    method restoreTable_2($abSqlTable is copy, $portion is copy) {
        my $tableName = $abSqlTable.getTableName_0();
        {
            my $path = (JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_BACKUP_PATH));
            my $current = $portion.getCurrent_0().intValue_0();
            if (($current == 0)) {
                if (JR.c('org::allbinary::logic::io::file::directory::Directory').create_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_1($path))) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                        $!jf_logUtil.putF_3((JR.s($!jf_ERROR_CREATING) ~ JR.s($path)), self, $!jf_METHOD_RESTORE_TABLE);
                    }
                }
            }
            my $backupFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_2($path, (JR.s($tableName) ~ JR.s($!jf_EXTENSION)));
            my $bufferedLineReader = JR.c('org::allbinary::logic::io::BufferedLineReader').new.jinit_BufferedLineReader_1($backupFile);
            my $size = $bufferedLineReader.getSize_0();
            my $section = JR.i64(JR.ldiv($size, $portion.getTotal_0().intValue_0()) + 1);
            my $start = JR.i64($section * $current);
            my $end = JR.i64($start + $section);
            if (($end > $size)) {
                $end = $size;
            }
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($!jf_TOTAL_LABEL);
            $stringBuffer.append_1($size);
            $stringBuffer.append_1($!jf_SECTION_LABEL);
            $stringBuffer.append_1($start);
            $stringBuffer.append_1($!jf_DASH);
            $stringBuffer.append_1($end);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD_RESTORE_TABLE);
            }
            $bufferedLineReader.readUpToLines_1($start);
            my $line = $!jf_stringUtil.jf_EMPTY_STRING;
            while ((($bufferedLineReader.getCurrent_0() < $end) && $bufferedLineReader.ready_0())) {
                $line = $bufferedLineReader.readLine_0();
                if (($line.length_0() > 1)) {
                    $abSqlTable.executeSQLStatement_1($line);
                }
            }
            $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
            $stringBuffer.append_1($!jf_TABLE_LABEL);
            $stringBuffer.append_1($tableName);
            $stringBuffer.append_1($!jf_PORTION_RESTORED);
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN79282 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79282, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79282;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                $!jf_logUtil.put_4("Restore Table Failed\nSQL Statement", self, $!jf_METHOD_RESTORE_TABLE, $e);
            }
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($!jf_TABLE_LABEL);
            $stringBuffer.append_1($tableName);
            $stringBuffer.append_1(' Restoration Failed');
            return $stringBuffer.toString_0();
                } else {
                    JR.throw($jcaughtN79282);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::sql::AbSqlTableUtil', org::allbinary::logic::communication::sql::AbSqlTableUtil);


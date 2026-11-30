# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql.connection.pool
use v6.d;
need JR;
need java::lang::Object;
my $jci_SqlConnectionPool;
my $jsf_SqlConnectionPool__instance = Any;

class org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_stdUtil is rw = Any;
    has $.jf_connectionHashMap is rw = Any;
    has $.jf_FIRST_NEW_CONNECTION_CREATED is rw = Any;
    has $.jf_FIRST is rw = Any;
    has $.jf_NEW_CONNECTION_FOR is rw = Any;
    has $.jf_CREATED is rw = Any;
    has $.jf_NUMBER_OF_SQL_CONNECTIONS_FOR is rw = Any;
    has $.jf_NUMBER_OF_SQL_CONNECTION_VECTORS is rw = Any;
    has $.jf_IS is rw = Any;
    has $.jf_CONNECTION_ALLREADY_CLOSED is rw = Any;
    has $.jf_METHOD_GET is rw = Any;
    has $.jf_METHOD_ADD is rw = Any;

    submethod TWEAK() { $jci_SqlConnectionPool or org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool.jclinit; }

    method jclinit() {
        return if $jci_SqlConnectionPool;
        $jci_SqlConnectionPool = True;
        $jsf_SqlConnectionPool__instance = JR.c('org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool').new.jinit_SqlConnectionPool_0();
    }
    method jsget_instance() is rw { $jci_SqlConnectionPool or org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool.jclinit; $jsf_SqlConnectionPool__instance }

    method initFields_SqlConnectionPool() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_stdUtil = JR.c('org::allbinary::logic::StdUtil').getInstance_0();
        $!jf_connectionHashMap = Any;
        $!jf_FIRST_NEW_CONNECTION_CREATED = 'First New Connection Created: ';
        $!jf_FIRST = 'First ';
        $!jf_NEW_CONNECTION_FOR = 'New Connection For ';
        $!jf_CREATED = ' Created';
        $!jf_NUMBER_OF_SQL_CONNECTIONS_FOR = 'Number Of Sql Connections for: ';
        $!jf_NUMBER_OF_SQL_CONNECTION_VECTORS = 'Number Of Sql Connection Vectors: ';
        $!jf_IS = ' is ';
        $!jf_CONNECTION_ALLREADY_CLOSED = 'Connection AllReady Closed';
        $!jf_METHOD_GET = 'get()';
        $!jf_METHOD_ADD = 'add()';
        self;
    }
    method getInstance_0() {
        $jci_SqlConnectionPool or org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool.jclinit;
        return $jsf_SqlConnectionPool__instance;
    }
    method jinit_SqlConnectionPool_0() {
        self.jinit_Object_0();
        self.initFields_SqlConnectionPool();
        self;
    }
    method get_1($url is copy) {
        if ((!($!jf_connectionHashMap).defined)) {
            $!jf_connectionHashMap = $!jf_stdUtil.createHashMap_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGPOOL)) {
                $!jf_logUtil.putF_3((JR.s($!jf_FIRST_NEW_CONNECTION_CREATED) ~ JR.s($url)), self, $!jf_METHOD_GET);
            }
            return JR.c('java::sql::DriverManager').getConnection_1($url);
        } else {
            my $connectionVector = $!jf_connectionHashMap.get_1($url);
            if ((!($connectionVector).defined)) {
                $connectionVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGPOOL)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1($!jf_FIRST);
                    $stringBuffer.append_1($!jf_NEW_CONNECTION_FOR);
                    $stringBuffer.append_1($url);
                    $stringBuffer.append_1($!jf_CREATED);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD_GET);
                }
                return JR.c('java::sql::DriverManager').getConnection_1($url);
            } elsif (($connectionVector.size_0() == 0)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGPOOL)) {
                    $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_NEW_CONNECTION_FOR).append_1($url).append_1($!jf_CREATED).toString_0(), self, $!jf_METHOD_GET);
                }
                return JR.c('java::sql::DriverManager').getConnection_1($url);
            } else {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                my $size = $connectionVector.size_0();
                {
                    my $i = 0;
                    loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                    my $sqlConnection = $connectionVector.get_1($i);
                    if ((!$sqlConnection.isClosed_0())) {
                        $connectionVector.remove_1($sqlConnection);
                        $!jf_connectionHashMap.put_2($url, $connectionVector);
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGPOOL)) {
                            $stringBuffer.delete_2(0, $stringBuffer.length_0());
                            $stringBuffer.append_1($!jf_NUMBER_OF_SQL_CONNECTIONS_FOR);
                            $stringBuffer.append_1($url);
                            $stringBuffer.append_1($!jf_IS);
                            $stringBuffer.appendint_1($connectionVector.size_0());
                            $!jf_logUtil.putF_3((JR.s($!jf_NUMBER_OF_SQL_CONNECTION_VECTORS) ~ JR.str($!jf_connectionHashMap.size_0())), self, $!jf_METHOD_GET);
                            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD_GET);
                        }
                        return $sqlConnection;
                    }
                }
                }
            }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGPOOL)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($!jf_NEW_CONNECTION_FOR);
            $stringBuffer.append_1($url);
            $stringBuffer.append_1($!jf_CREATED);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD_GET);
        }
        return JR.c('java::sql::DriverManager').getConnection_1($url);
    }
    method add_2($url is copy, $sqlConnection is copy) {
        if ((!$sqlConnection.isClosed_0())) {
            my $connectionVector = Any;
            if ((!($!jf_connectionHashMap).defined)) {
                $!jf_connectionHashMap = $!jf_stdUtil.createHashMap_0();
                $connectionVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
                $connectionVector.add_1($sqlConnection);
            } else {
                $connectionVector = $!jf_connectionHashMap.get_1($url);
                if ((!($connectionVector).defined)) {
                    $connectionVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
                }
                $connectionVector.add_1($sqlConnection);
                $!jf_connectionHashMap.put_2($url, $connectionVector);
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGPOOL)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1($!jf_NUMBER_OF_SQL_CONNECTIONS_FOR);
                $stringBuffer.append_1($url);
                $stringBuffer.append_1($!jf_IS);
                $stringBuffer.appendint_1($connectionVector.size_0());
                $!jf_logUtil.putF_3((JR.s($!jf_NUMBER_OF_SQL_CONNECTION_VECTORS) ~ JR.str($!jf_connectionHashMap.size_0())), self, $!jf_METHOD_ADD);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_METHOD_ADD);
            }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGPOOL)) {
            $!jf_logUtil.putF_3($!jf_CONNECTION_ALLREADY_CLOSED, self, $!jf_METHOD_ADD);
        }
    }
}


JR.register('org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool', org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool);


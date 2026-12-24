/**
 * Testing RFC connection
 */

using {RQ2CLNT100_CAP_TEST as CS_FM} from './external/RQ2CLNT100_CAP_TEST';

@path: '/rfcTestRetry'
service RFCTest {

    entity InputParams {
        key Id : Integer;
        cnItem: String;
        salesCon:String;
    }
    
    function getUserRoles()                 returns String;
    action getContractDetails(cnItem: String,salesCon:String,destination: String) returns many String;
}

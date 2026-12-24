const cds = require('@sap/cds');
const logger = cds.log("service log");

module.exports = async (srv) => {

    srv.on("getContractDetails", async (req) => {
        try {
            let {cnItem,salesCon,destination}=req.data;
            const rfc =await cds.connect.to(destination);
            const fmResult =await rfc.Z_SD_GET_CONTRACT_EQUI_DETAIL({I_CONTRACT_ITEM:cnItem,I_SALES_CONTRACT:salesCon});
            logger.info("fmResult: ", fmResult);
            return fmResult
        }
        catch (err) {
            logger.error("Error in getting RFC: ",err.message);
            return err.message;
        }
    })

    srv.on("getUserRoles", req => {
        const user = req.user.id;
        return user;
    })
}

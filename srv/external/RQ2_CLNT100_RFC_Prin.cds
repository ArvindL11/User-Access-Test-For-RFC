/* checksum : 30031ad643b6d964d6557799e3a8210c */
@cds.external : true
@protocol : 'rfc'
service RQ2_CLNT100_RFC_Prin {
  action Z_SD_GET_CONTRACT_EQUI_DETAIL(
    /** Sales Document Item */
    @RFCAbapType : 'N'
    @RFCParameterType : 'Import'
    I_CONTRACT_ITEM : String(6),
    /** Sales Contract Document */
    @RFCParameterType : 'Import'
    I_SALES_CONTRACT : String(10) not null,
    /** Additional attributes in the header data of technical object */
    @RFCParameterType : 'Table'
    T_EQUIP_ADDDETAILS : many DDIC.ALM_ME_ADD_HEADER_DATA,
    /** Header Data for Technical Object */
    @RFCParameterType : 'Table'
    T_EQUI_HEADER : many DDIC.ALM_ME_TOB_HEADER,
    /** Warranty Data for Technical Object */
    @RFCParameterType : 'Table'
    T_EQUI_WARRANTIES : many DDIC.ALM_ME_TOB_WARRANTY,
    /** Return Parameter */
    @RFCParameterType : 'Table'
    T_RETURN : many DDIC.BAPIRET2
  ) returns Z_SD_GET_CONTRACT_EQUI_DETAIL.ResultType;

  type Z_SD_GET_CONTRACT_EQUI_DETAIL.ResultType {
    /** Additional attributes in the header data of technical object */
    @RFCParameterType : 'Table'
    T_EQUIP_ADDDETAILS : many DDIC.ALM_ME_ADD_HEADER_DATA;
    /** Header Data for Technical Object */
    @RFCParameterType : 'Table'
    T_EQUI_HEADER : many DDIC.ALM_ME_TOB_HEADER;
    /** Warranty Data for Technical Object */
    @RFCParameterType : 'Table'
    T_EQUI_WARRANTIES : many DDIC.ALM_ME_TOB_WARRANTY;
    /** Return Parameter */
    @RFCParameterType : 'Table'
    T_RETURN : many DDIC.BAPIRET2;
  };

  type DDIC.ALM_ME_ADD_HEADER_DATA {
    OBJNR : String(18);
    MANFACTURE : String(30);
    MANCOUNTRY : String(3);
    MANMODEL : String(20);
    CONSTYEAR : String(4);
    CONSTMONTH : String(2);
    MANPARNO : String(30);
    MANSERNO : String(30);
    ABCINDIC : String(1);
    SORTFIELD : String(30);
    OBJ_WEIGHT : Decimal;
    OBJ_SIZE : String(18);
    INVENTORY : String(25);
    START_FROM : Date;
    GEWEI : String(3);
    CITY2 : String(40);
  };

  type DDIC.ALM_ME_TOB_HEADER {
    EQUNR : String(18);
    TPLNR : String(30);
    FUNCLOC_DISP : String(40);
    BEGRU : String(4);
    EQTYP : String(1);
    EQART : String(10);
    LVORM : String(1);
    INVNR : String(25);
    GROES : String(18);
    BRGEW : Decimal;
    GEWEI : String(3);
    ANSDT : Date;
    ANSWT : Decimal;
    WAERS : String(5);
    ELIEF : String(10);
    GWLEN : Date;
    GWLDT : Date;
    WDBWT : Decimal;
    HERST : String(30);
    HERLD : String(3);
    HZEIN : String(30);
    SERGE : String(30);
    TYPBZ : String(20);
    BAUJJ : String(4);
    BAUMM : String(2);
    APLKZ : String(1);
    AULDT : Date;
    INBDT : Date;
    @RFCAbapType : 'N'
    EQLFN : String(3);
    GWLDV : Date;
    OBJNR : String(22);
    EQSNR : String(18);
    @RFCAbapType : 'N'
    CUOBJ : String(18);
    KRFKZ : String(1);
    KMATN : String(40);
    MATNR : String(40);
    SERNR : String(18);
    WERK : String(4);
    LAGER : String(4);
    CHARGE : String(10);
    KUNDE : String(10);
    WARPL : String(12);
    IMRC_POINT : String(12);
    REVLV : String(2);
    MGANR : String(20);
    BEGRUI : String(1);
    S_EQUI : String(1);
    S_SERIAL : String(1);
    S_KONFI : String(1);
    S_SALE : String(1);
    S_FHM : String(1);
    S_ELSE : String(1);
    S_ISU : String(1);
    S_EQBS : String(1);
    S_FLEET : String(1);
    BSTVP : String(1);
    SPARTE : String(2);
    HANDLE : String(22);
    TSEGTP : String(10);
    EMATN : String(40);
    DATBI : Date;
    @RFCAbapType : 'N'
    EQUZN : String(3);
    TIMBI : Time;
    ESTAI : String(1);
    ESTAE : String(4);
    DATAB : Date;
    IWERK : String(4);
    IWERKI : String(1);
    SUBMT : String(40);
    MAPAR : String(30);
    HEQUI : String(18);
    INGRP : String(3);
    INGRPI : String(1);
    PM_OBJTY : String(2);
    TIDNR : String(25);
    TIDNRI : String(1);
    KUND1 : String(10);
    KUND2 : String(10);
    KUND3 : String(10);
    LIZNR : String(20);
    RBNR : String(9);
    RBNR_I : String(1);
    IBLNR : String(10);
    BLDAT : Date;
    LVORM_Z : String(1);
    @RFCAbapType : 'N'
    EQLFN_Z : String(3);
    @RFCAbapType : 'N'
    WKCTR : String(8);
    WKCTRI : String(1);
    SPRAS : String(1);
    KZLTX : String(1);
    SHTXT : String(40);
    MLANG : String(1);
    TPLKZ : String(5);
    FLTYP : String(1);
    TPLMA : String(30);
    TPLMA_DISP : String(40);
    TRPNR : String(30);
    PSTAE : String(4);
    SUBMTI : String(1);
    MAPARI : String(1);
    IEQUI : String(1);
    IEQUII : String(1);
    EINZL : String(1);
    POSNR : String(4);
    ISTYP : String(1);
    PREMS : String(10);
    ILOAN : String(12);
    ABCKZ : String(1);
    ABCKZI : String(1);
    EQFNR : String(30);
    EQFNRI : String(1);
    SWERK : String(4);
    SWERKI : String(1);
    STORT : String(10);
    STORTI : String(1);
    MSGRP : String(8);
    MSGRPI : String(1);
    BEBER : String(3);
    BEBERI : String(1);
    CR_OBJTY : String(2);
    @RFCAbapType : 'N'
    PPSID : String(8);
    PPSIDI : String(1);
    GSBER : String(4);
    GSBERI : String(1);
    KOKRS : String(4);
    KOKRSI : String(1);
    KOSTL : String(10);
    KOSTLI : String(1);
    @RFCAbapType : 'N'
    PROID : String(8);
    PROIDI : String(1);
    BUKRS : String(4);
    BUKRSI : String(1);
    ANLNR : String(12);
    ANLNRI : String(1);
    ANLUN : String(4);
    ANLUNI : String(1);
    DAUFN : String(12);
    DAUFNI : String(1);
    AUFNR : String(12);
    AUFNRI : String(1);
    TPLNRI : String(1);
    VKORG : String(4);
    VKORGI : String(1);
    VTWEG : String(2);
    VTWEGI : String(1);
    SPART : String(2);
    SPARTI : String(1);
    ADRNR : String(10);
    ADRNRI : String(1);
    OWNER : String(1);
    VKBUR : String(4);
    VKGRP : String(3);
    HEQUI_SHTXT : String(40);
    TPLNR_SHTXT : String(40);
    TPLMA_SHTXT : String(40);
    XA_STAT_PROF : String(8);
    NAME1 : String(40);
    STREET : String(60);
    POST_CODE1 : String(10);
    CITY1 : String(40);
    COUNTRY : String(3);
    TEL_NUMBER : String(30);
  };

  type DDIC.ALM_ME_TOB_WARRANTY {
    TECHNICAL_OBJECT : String(22);
    WARRANTY_CATEGORY : String(1);
    WARRANTY_TYPE : String(1);
    WARRANTY_START : Date;
    WARRANTY_END : Date;
    MASTER_WARRANTY : String(20);
    @RFCAbapType : 'N'
    CHECK_RESULT : String(2);
    CHECK_DATE : Date;
  };

  type DDIC.BAPIRET2 {
    TYPE : String(1);
    ID : String(20);
    @RFCAbapType : 'N'
    NUMBER : String(3);
    MESSAGE : String(220);
    LOG_NO : String(20);
    @RFCAbapType : 'N'
    LOG_MSG_NO : String(6);
    MESSAGE_V1 : String(50);
    MESSAGE_V2 : String(50);
    MESSAGE_V3 : String(50);
    MESSAGE_V4 : String(50);
    PARAMETER : String(32);
    ROW : Integer;
    FIELD : String(30);
    SYSTEM : String(10);
  };
};


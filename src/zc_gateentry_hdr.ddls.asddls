@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gate entry consumption'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_GATEENTRY_hdr
  provider contract transactional_query
  as projection on ZI_GATEENTRY_hdr 
{
  @Search.defaultSearchElement: true
  key Zgate,
      Plant,
      Gateindt,
      Gateinout,
      Gateoutdt,
      Gateoutout,
      Vehno,
      Oname,
      Drvlicen,
      Remark,
      Bill,
      Tare,
      Gross,
      Net,
      Chk,

      _ADV_item : redirected to composition child ZC_GATEENTRY_ITM
      // Make association public
}

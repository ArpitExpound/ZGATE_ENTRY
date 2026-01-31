@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gate entry header'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_GATEENTRY_hdr
  as select from ztgate_hdr
  composition [0..*] of ZI_GATEENTRY_ITM as _ADV_item
  //composition of target_data_source_name as _association_name
{
  key zgate      as Zgate,
      plant      as Plant,
      gateindt   as Gateindt,
      gateinout  as Gateinout,
      gateoutdt  as Gateoutdt,
      gateoutout as Gateoutout,
      vehno      as Vehno,
      oname      as Oname,
      drvlicen   as Drvlicen,
      remark     as Remark,
      bill       as Bill,
      tare       as Tare,
      gross      as Gross,
      net        as Net,
      chk        as Chk,
      _ADV_item
      //    _association_name // Make association public
}

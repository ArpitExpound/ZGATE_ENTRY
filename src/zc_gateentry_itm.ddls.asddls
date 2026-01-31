@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view item'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@Metadata.allowExtensions: true

define view entity ZC_GATEENTRY_ITM
  as projection on ZI_GATEENTRY_ITM as _ADV_item
{
  key Zgate,
      Ebeln,
      Ebelp,
      Vend,
      Name,
      Mat,
      Matdesc,
      OrderQty,
      ReceivedQty,
      Uom,
      BillNo,
      Remark,

      _ADV_HEAD : redirected to parent ZC_GATEENTRY_hdr

}

@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Gate entry item'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_GATEENTRY_ITM
  as select from ztgate_item
  association to parent ZI_GATEENTRY_hdr as _ADV_HEAD on $projection.Zgate = _ADV_HEAD.Zgate
{
  key zgate        as Zgate,
      ebeln        as Ebeln,
      ebelp        as Ebelp,
      vend         as Vend,
      name         as Name,
      mat          as Mat,
      matdesc      as Matdesc,
      order_qty    as OrderQty,
      received_qty as ReceivedQty,
      uom          as Uom,
      bill_no      as BillNo,
      remark       as Remark,
      _ADV_HEAD
}

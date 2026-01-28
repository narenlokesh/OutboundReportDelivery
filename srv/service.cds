using { outbounddelivery as outbound } from './external/outbounddelivery';
using { SALESORDER as sales } from './external/SALESORDER';
using { API_MRP_MATERIALS_SRV_01 as material } from './external/API_MRP_MATERIALS_SRV_01';
service MyService {
 entity Header{
// outbounddelivery header fields
@title : 'DlvUser'
    CreatedByUser : String(12);
@title : 'Wgt in KG'  
    HeaderNetWeight : Decimal(15, 3);
@title : 'Grs. Wt.'
    HeaderGrossWeight : Decimal(15, 3);
@title : 'Created on' 
    CreationDate : Timestamp;
@title : 'Del.Type'
    DeliveryDocumentType : String(4);
@title : 'Inco 2'
    IncotermsTransferLocation : String(28);
@title : 'Inco 1'
    IncotermsClassification : String(3);
@title : 'Dlv Priority'
    DeliveryPriority : String(2);
@title : 'DlvTime'
    DeliveryTime : Time;
 
 // outbounddelivery items fields
 @title : 'Delv/Item'
    key DeliveryDocumentItem : String(6);
@title : 'Qty'
    OriginalDeliveryQuantity : Decimal(13, 3);
@title : 'Stor. Loc.'
    StorageLocation : String(4);
// outbounddelivery handling items fields
@title : 'Material #'
   Material : String(40) not null;
@title : 'Material Description'
   MaterialName : String(40) not null;
@title : 'Total No. Cartons'
   HandlingUnitQuantity : Decimal(15, 3) not null;
// OutBoundDeliveryPatnerAddress fields
@title : 'City'
  CityName : String(40) not null;
@title : 'Cntry'
  Country : String(3) not null;
@title : 'Ship-to-Name'
  FullName : String(80) not null;
@title : 'Cty'
  CityCode : String(12) not null;
// 'Outbound Delivery Partners' fields
@title : 'Cust Name'
  Customer : String(10) not null;
// sales order header fields
@title : 'PO Number'
  PurchaseOrderByCustomer : String(35);
// sales order items fields
@title : 'Sales/Item'
key SalesOrderItem : String(6) not null;
@title : 'Cust Req Ship Date'
RequestedDeliveryDate : Date;
 // material api
 @title : 'SpecProcId'
 MaterialProcurementProfile : String(2);

 }
    

}
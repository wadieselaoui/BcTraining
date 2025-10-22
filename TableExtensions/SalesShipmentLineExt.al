tableextension 50211 SalesShipmentLineExt extends "Sales Shipment Line"
{
    fields
    {
        field(50100; "Eco-Participation"; Decimal)
        {
            Caption = 'Eco-Participation';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 4;
        }
    }
}

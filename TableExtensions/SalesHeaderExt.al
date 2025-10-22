tableextension 50201 SalesHeaderExt extends "Sales Header"
{
    fields
    {
        field(50100; "Total Eco-Participation"; Decimal)
        {
            Caption = 'Total eco-participation', Comment = 'FRA="Total éco-participation"';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 4;
        }
    }
}

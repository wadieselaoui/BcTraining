tableextension 50113 SalesCrMemoLineExt extends "Sales Cr.Memo Line"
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
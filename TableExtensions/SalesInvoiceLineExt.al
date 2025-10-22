tableextension 50212 SalesInvoiceLineExt extends "Sales Invoice Line"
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
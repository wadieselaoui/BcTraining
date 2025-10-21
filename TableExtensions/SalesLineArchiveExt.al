tableextension 50114 SalesLineArchiveExt extends "Sales Line Archive"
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
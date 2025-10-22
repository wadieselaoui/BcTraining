table 50212 "EcoParticipation Rates"
{
    Caption = 'Eco-participation scales', comment = 'FRA="Barèmes eco-participation"';

    fields
    {
        field(1; "Start Date"; Date)
        {
            Caption = 'Start date', Comment = 'FRA="Date début"';
        }
        field(2; "EcoParticipation Code"; Code[20])
        {
            Caption = 'Eco-participation code', Comment = 'FRA="Code eco-participation"';
        }
        field(3; "Description"; Text[100])
        {
            Caption = 'Description', Comment = 'FRA="Description"';
        }
        field(4; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unité', Comment = 'FRA="Unit"';
            TableRelation = "Unit of Measure"."Code";
        }
        field(5; "Unit Price Excl. VAT"; Decimal)
        {
            Caption = 'Unit price HT', Comment = 'FRA="Prix unitaire HT"';
            DecimalPlaces = 0 : 4;
        }
    }

    keys
    {
        key(PK; "Start Date", "EcoParticipation Code")
        {
            Clustered = true;
        }
    }
}

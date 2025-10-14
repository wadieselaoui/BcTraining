table 50100 "EcoParticipation Rates"
{
    Caption = 'Barèmes eco-participation';
    DataClassification = ToBeClassified; // À ajuster selon classification

    fields
    {
        field(1; "Start Date"; Date)
        {
            Caption = 'Date début';
            DataClassification = ToBeClassified;
        }
        field(2; "EcoParticipation Code"; Code[20])
        {
            Caption = 'Code eco-participation';
            DataClassification = ToBeClassified;
        }
        field(3; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(4; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unité';
            TableRelation = "Unit of Measure"."Code";
            DataClassification = ToBeClassified;
        }
        field(5; "Unit Price Excl. VAT"; Decimal)
        {
            Caption = 'Prix unitaire HT DS';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 4; // Ajuste la précision comme nécessaire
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

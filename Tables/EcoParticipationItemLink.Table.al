table 50105 "EcoParticipation Item Link"
{
    Caption = 'Eco-participation lien article';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "EcoParticipation Type"; Code[20])
        {
            Caption = 'Type eco-participation';
            DataClassification = ToBeClassified;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'N° article';
            DataClassification = ToBeClassified;
        }
        field(3; "EcoParticipation Code"; Code[20])
        {
            Caption = 'Code eco-participation';
            DataClassification = ToBeClassified;
        }
        field(4; "Unit Coefficient"; Decimal)
        {
            Caption = 'Coefficient unité';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 4;
        }
    }

    keys
    {
        key(PK; "EcoParticipation Type", "Item No.", "EcoParticipation Code")
        {
            Clustered = true;
        }
    }
}

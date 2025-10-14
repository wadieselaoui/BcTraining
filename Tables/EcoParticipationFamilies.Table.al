table 50104 "EcoParticipation Families"
{
    Caption = 'Familles eco-participation';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Eco Tax Type"; Code[20])
        {
            Caption = 'Type eco taxe';
            DataClassification = ToBeClassified;
        }
        field(2; "Code"; Code[20])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(3; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Eco Tax Type", "Code")
        {
            Clustered = true;
        }
    }
}

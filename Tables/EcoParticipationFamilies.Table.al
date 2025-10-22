table 50204 "EcoParticipation Families"
{
    Caption = 'Familles eco-participation';

    fields
    {
        field(1; "Eco Tax Type"; Code[20])
        {
            Caption = 'Eco tax type', Comment = 'FRA="Type eco taxe"';
        }
        field(2; "Code"; Code[20])
        {
            Caption = 'Code', Comment = 'FRA="Code"';
        }
        field(3; "Description"; Text[100])
        {
            Caption = 'Description', Comment = 'FRA="Description"';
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

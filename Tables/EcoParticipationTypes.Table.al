table 50203 "EcoParticipation Types"
{
    Caption = 'Eco-participation types', comment = 'FRA="Types eco-participation"';

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code', Comment = 'FRA="Code"';
        }
        field(2; "Description"; Text[50])
        {
            Caption = 'Description', Comment = 'FRA="Description"';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}

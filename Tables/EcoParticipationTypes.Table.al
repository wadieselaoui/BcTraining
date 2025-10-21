table 50103 "EcoParticipation Types"
{
    Caption = 'Eco-participation types', Comment = 'FRA="Types eco-participation"';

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

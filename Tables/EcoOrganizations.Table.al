table 50252 "Eco Organizations"
{
    Caption = 'Eco-Organisations', Comment = 'FRA="Eco-Organisation"';

    DataClassification = ToBeClassified;

    fields
    {
        field(50150; "Code"; Code[20])
        {
            Caption = 'Code', Comment = 'FRA="Code"';
        }
        field(50151; "Description"; Text[50])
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

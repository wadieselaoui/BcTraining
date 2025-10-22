table 50208 "Clause Eco-Participation"
{
    Caption = 'Eco-Participation Clause', Comment = 'FRA="Clause éco-participation"';

    fields
    {
        field(1; "Type Eco Participation"; Code[20])
        {
            Caption = 'Eco-participation Type', Comment = 'FRA="Type éco-participation"';
        }

        field(2; "Code"; Code[20])
        {
            Caption = 'Eco-participation Code', Comment = 'FRA="Code éco-participation"';
        }

        field(3; "Description"; Text[100])
        {
            Caption = 'Description', Comment = 'FRA="Description"';
        }

        field(4; "Description Line Document"; Text[250])
        {
            Caption = 'Line Description', Comment = 'FRA="Description de ligne de document"';
        }
    }

    keys
    {
        key(PK; "Type Eco Participation", "Code")
        {
            Clustered = true;
        }
    }
}

table 50207 "Clause Eco-Participation TypeD"
{
    Caption = 'Eco-Participation Clause per Document Type', Comment = 'FRA="Clause éco-participation par type de document"';

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Clause Code', Comment = 'FRA="Code de clause"';
            TableRelation = "Clause Eco-Participation".Code WHERE("Type Eco Participation" = FIELD("Type Eco Participation"));
        }

        field(2; "Type Document"; Enum "Eco Participation Document Type")
        {
            Caption = 'Document Type', Comment = 'FRA="Type de document"';
        }

        field(3; "Description"; Text[100])
        {
            Caption = 'Description', Comment = 'FRA="Description"';
        }

        field(4; "Type Eco Participation"; Code[20])
        {
            Caption = 'Eco-participation Type', Comment = 'FRA="Type éco-participation"';
            TableRelation = "Clause Eco-Participation"."Type Eco Participation";
        }
    }

    keys
    {
        key(PK; "Code", "Type Document")
        {
            Clustered = true;
        }
    }
}

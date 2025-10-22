table 50202 "Clause Eco-Participation Trans"
{
    Caption = 'Eco-Participation Clause Translation', Comment = 'FRA="Traduction des clauses éco-participation"';

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Clause Code', Comment = 'FRA="Code de clause"';
            TableRelation = "Clause Eco-Participation".Code;
        }

        field(2; "Type Document"; Enum "Eco Participation Document Type")
        {
            Caption = 'Document Type', Comment = 'FRA="Type de document"';
        }

        field(3; "Language Code"; Code[10])
        {
            Caption = 'Language Code', Comment = 'FRA="Code langue"';
            TableRelation = Language.Code;
        }

        field(4; "Description"; Text[250])
        {
            Caption = 'Translation Description', Comment = 'FRA="Description traduite"';
        }
    }

    keys
    {
        key(PK; "Code", "Type Document", "Language Code")
        {
            Clustered = true;
        }
    }
}

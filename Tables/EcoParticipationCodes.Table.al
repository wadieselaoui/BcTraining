table 50101 "EcoParticipation Codes"
{
    Caption = 'Eco-participation codes', Comment = 'FRA="Codes eco-participation"';

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code', Comment = 'FRA="Code"';
        }
        field(2; "Description"; Text[100])
        {
            Caption = 'Description', Comment = 'FRA="Description"';
        }
        field(3; "Type"; Code[20])
        {
            Caption = 'Type', Comment = 'FRA="Type"';
        }
        field(4; "Family"; Code[20])
        {
            Caption = 'Family', Comment = 'FRA="Famille"';
        }
        field(5; "Eco-Organization"; Code[20])
        {
            Caption = 'Eco-Organization', Comment = 'FRA="Eco-organisme"';
        }

        field(6; "Product Posting Group Code"; Code[20])
        {
            Caption = 'Product accounting group code', Comment = 'FRA="Code groupes compta. produit"';
            TableRelation = "Gen. Product Posting Group".Code;
        }
        field(7; TEST; Boolean)
        {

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

table 50157 "EcoParticipation Posting Group"
{

    fields
    {
        field(50150; Code; Code[20])
        {
            Caption = 'Group code for eco-participation product account', Comment = 'FRA="Code groupe compta produit éco-participation"';
        }
        field(50151; Description; Text[100])
        {
            Caption = 'Description', Comment = 'FRA="Description"';
        }
        field(3; "Sales Account"; Code[20])
        {
            Caption = 'Sales account', Comment = 'FRA="Compte de vente"';
            TableRelation = "G/L Account";
        }
        field(4; "Purchase Account"; Code[20])
        {
            Caption = 'Purchase account', Comment = 'FRA="Compte d''achat"';
            TableRelation = "G/L Account";
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }
}

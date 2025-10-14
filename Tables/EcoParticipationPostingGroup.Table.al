table 50157 "EcoParticipation Posting Group"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(50150; Code; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code groupe compta produit éco-participation';
        }
        field(50151; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Sales Account"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Compte de vente';
            TableRelation = "G/L Account";
        }
        field(4; "Purchase Account"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Compte d''achat';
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

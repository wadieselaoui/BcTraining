table 50205 "EcoParticipation Item Link"
{
    Caption = 'Eco-participation article link', comment = 'FRA="Eco-participation lien article"';

    fields
    {
        field(1; "EcoParticipation Type"; Code[20])
        {
            Caption = 'Eco-participation type', Comment = 'FRA="Type eco-participation"';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.', Comment = 'FRA="N° article"';
        }
        field(3; "EcoParticipation Code"; Code[20])
        {
            Caption = 'Eco-participation code', Comment = 'FRA="Code eco-participation"';
        }
        field(4; "Unit Coefficient"; Decimal)
        {
            Caption = 'Unit coefficient', Comment = 'FRA="Coefficient unité"';
            DecimalPlaces = 0 : 4;
        }
        field(5; "Product Posting Group Code"; Code[20])
        {
            Caption = 'Product accounting group code', Comment = 'FRA="Code groupes compta. produit"';
            TableRelation = "Gen. Product Posting Group".Code;
        }
    }

    keys
    {
        key(PK; "EcoParticipation Type", "Item No.", "EcoParticipation Code")
        {
            Clustered = true;
        }
    }
}

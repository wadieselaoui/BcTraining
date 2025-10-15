table 50101 "EcoParticipation Codes"
{
    Caption = 'Codes eco-participation';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(3; "Type"; Code[20])
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
        }
        field(4; "Family"; Code[20])
        {
            Caption = 'Famille';
            DataClassification = ToBeClassified;
        }
        field(5; "Eco-Organism"; Code[20])
        {
            Caption = 'Eco-organisme';
            DataClassification = ToBeClassified;
        }

        // 🆕 Champ ajouté pour le Lot 2 :
        field(6; "Product Posting Group Code"; Code[20])
        {
            Caption = 'Code groupes compta. produit';
            TableRelation = "Gen. Product Posting Group".Code;
            DataClassification = ToBeClassified;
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

table 50106 "EcoParticipation Line Link"
{
    Caption = 'Eco-participation lien ligne';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document Type"; Enum "Document Type Enum")
        {
            Caption = 'Type document';
            DataClassification = ToBeClassified;
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'N° document';
            DataClassification = ToBeClassified;
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'N° ligne';
            DataClassification = ToBeClassified;
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'N° article';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                EcoMgt: Codeunit "EcoParticipation Mgt";
            begin
                EcoMgt.UpdateEcoParticipationCode(Rec);
            end;
        }
        field(5; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unité';
            TableRelation = "Unit of Measure"."Code";
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                EcoMgt: Codeunit "EcoParticipation Mgt";
            begin
                EcoMgt.UpdateEcoParticipationAmount(Rec);
            end;
        }
        field(6; "Quantity"; Decimal)
        {
            Caption = 'Quantité';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 4;


        }
        field(7; "EcoParticipation Code"; Code[20])
        {
            Caption = 'Code eco-participation';
            DataClassification = ToBeClassified;
        }
        field(8; "Coefficient"; Decimal)
        {
            Caption = 'Coefficient';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 4;
        }
        field(9; "Unit Price"; Decimal)
        {
            Caption = 'Prix unitaire';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 4;
        }
        field(10; "Amount Excl. VAT"; Decimal)
        {
            Caption = 'Montant HT';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 4;
        }
        // 🆕 Champ ajouté pour la gestion comptable
        field(11; "Product Posting Group Code"; Code[20])
        {
            Caption = 'Code groupes compta. produit';
            TableRelation = "Gen. Product Posting Group".Code;
            DataClassification = ToBeClassified;
        }
        // 🆕 Champ pour verrouiller (griser) la ligne d’éco-participation
        field(12; "Blocked"; Boolean)
        {
            Caption = 'Verrouillé';
            DataClassification = ToBeClassified;
        }

        // 🆕 Champ pour gérer la TVA dédiée (copie du code groupe TVA de l'article principal)
        field(13; "VAT Prod. Posting Group"; Code[20])
        {
            Caption = 'Groupe TVA Produit';
            TableRelation = "VAT Product Posting Group".Code;
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(PK; "Document Type", "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        EcoParticipationMgt: Codeunit "EcoParticipation Mgt";
    begin
        EcoParticipationMgt.CreateEcoParticipationLines(Rec);
    end;

    trigger OnModify()
    var
        EcoParticipationMgt: Codeunit "EcoParticipation Mgt";
    begin
        EcoParticipationMgt.CreateEcoParticipationLines(Rec);
    end;
}

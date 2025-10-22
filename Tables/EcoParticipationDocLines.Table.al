table 50206 "EcoParticipation Line Link"
{
    Caption = 'Eco-participation lien ligne';

    fields
    {
        field(1; "Document Type"; Enum "Eco Participation Document Type")
        {
            Caption = 'Document type', Comment = 'FRA="Type document"';
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document NO.', Comment = 'FRA="N° document"';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line N°', Comment = 'FRA="N° ligne"';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item NO.', Comment = 'FRA="N° article"';

            trigger OnValidate()
            var
                EcoMgt: Codeunit "EcoParticipation Mgt";
            begin
                EcoMgt.UpdateEcoParticipationCode(Rec);
            end;
        }
        field(5; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit', Comment = 'FRA="Unité"';
            TableRelation = "Unit of Measure"."Code";
            trigger OnValidate()
            var
                EcoMgt: Codeunit "EcoParticipation Mgt";
            begin
                EcoMgt.UpdateEcoParticipationAmount(Rec);
            end;
        }
        field(6; "Quantity"; Decimal)
        {
            Caption = 'Quantity', Comment = 'FRA="Quantité"';
            DecimalPlaces = 0 : 4;


        }
        field(7; "EcoParticipation Code"; Code[20])
        {
            Caption = 'Eco-participation code', Comment = 'FRA="Code eco-participation"';
        }
        field(8; "Coefficient"; Decimal)
        {
            Caption = 'Coefficient', Comment = 'FRA="Coefficient"';
            DecimalPlaces = 0 : 4;
        }
        field(9; "Unit Price"; Decimal)
        {
            Caption = 'Unit price', Comment = 'FRA="Prix unitaire"';
            DecimalPlaces = 0 : 4;
        }
        field(10; "Amount Excl. VAT"; Decimal)
        {
            Caption = 'Amount HT', Comment = 'FRA="Montant HT"';
            DecimalPlaces = 0 : 4;
        }
        field(11; "Product Posting Group Code"; Code[20])
        {
            Caption = 'Product accounting group code', Comment = 'FRA="Code groupes compta. produit"';
            TableRelation = "Gen. Product Posting Group".Code;
        }
        field(12; "Blocked"; Boolean)
        {
            Caption = 'Locked', Comment = 'FRA="Verrouillé"';
        }

        field(13; "VAT Prod. Posting Group"; Code[20])
        {
            Caption = 'VAT Product Group', Comment = 'FRA="Groupe TVA Produit"';
            TableRelation = "VAT Product Posting Group".Code;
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

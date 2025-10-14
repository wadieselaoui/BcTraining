codeunit 50100 "EcoParticipation Mgt"
{
    procedure UpdateEcoParticipationCode(var EcoLine: Record "EcoParticipation Line Link")
    var
        EcoItemLink: Record "EcoParticipation Item Link";
        EcoRates: Record "EcoParticipation Rates";
    begin
        EcoItemLink.SetRange("Item No.", EcoLine."Item No.");

        if EcoItemLink.FindFirst() then begin
            EcoLine."EcoParticipation Code" := EcoItemLink."EcoParticipation Code";

            EcoLine."Coefficient" := EcoItemLink."Unit Coefficient";

            EcoRates.SetRange("EcoParticipation Code", EcoLine."EcoParticipation Code");

            if EcoRates.FindLast() then
                EcoLine."Unit Price" := EcoRates."Unit Price Excl"
            else
                EcoLine."Unit Price" := 0;
        end else begin
            EcoLine."EcoParticipation Code" := '';
            EcoLine."Coefficient" := 0;
        end;

    end;

    procedure UpdateEcoParticipationAmount(var EcoLine: Record "EcoParticipation Line Link")
    var
        ItemUOM: Record "Item Unit of Measure";
        QtyPerUnit: Decimal;
    begin
        ItemUOM.SetRange("Item No.", EcoLine."Item No.");
        ItemUOM.SetRange(Code, EcoLine."Unit of Measure Code");

        if ItemUOM.FindFirst() then
            QtyPerUnit := EcoLine.Quantity * ItemUOM."Qty. per Unit of Measure"
        else
            QtyPerUnit := EcoLine.Quantity;

        EcoLine."Amount Excl. VAT" := EcoLine.Coefficient * EcoLine."Unit Price" * QtyPerUnit;
    end;

    procedure CreateEcoParticipationLines(var DocumentLine: Record "EcoParticipation Line Link")
    var
        EcoItemLink: Record "EcoParticipation Item Link";
        EcoRate: Record "EcoParticipation Rates";
        EcoCode: Record "EcoParticipation Codes"; // table 2
        NewLine: Record "EcoParticipation Line Link";
        NextLineNo: Integer;
    begin
        EcoItemLink.SetRange("Item No.", DocumentLine."Item No.");

        if EcoItemLink.FindSet() then begin
            NextLineNo := DocumentLine."Line No.";

            repeat
                NewLine.Init();
                NewLine."Document Type" := DocumentLine."Document Type";
                NewLine."Document No." := DocumentLine."Document No.";
                NextLineNo += 10000;
                NewLine."Line No." := NextLineNo;
                NewLine."Item No." := DocumentLine."Item No.";
                NewLine.Quantity := DocumentLine.Quantity;
                NewLine."Unit of Measure Code" := DocumentLine."Unit of Measure Code";

                // 🔹 Informations EcoParticipation depuis la table 6
                NewLine."EcoParticipation Code" := EcoItemLink."EcoParticipation Code";
                NewLine.Coefficient := EcoItemLink."Unit Coefficient";

                // 🔹 Prix unitaire depuis la table 1 (Barèmes)
                EcoRate.SetRange("EcoParticipation Code", NewLine."EcoParticipation Code");
                if EcoRate.FindLast() then
                    NewLine."Unit Price" := EcoRate."Unit Price Excl"
                else
                    NewLine."Unit Price" := 0;

                // 🔹 Groupe compta produit depuis la table 2
                if EcoCode.Get(NewLine."EcoParticipation Code") then
                    NewLine."Product Posting Group Code" := EcoCode."Product Posting Group Code"
                else
                    NewLine."Product Posting Group Code" := '';

                // 🔹 Calcul du montant
                UpdateEcoParticipationAmount(NewLine);

                // 🔹 Insertion de la ligne complète
                NewLine.Insert();

            until EcoItemLink.Next() = 0;
        end;
    end;

}


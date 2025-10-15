codeunit 50120 "EcoParticipation Posting Mgt"
{
    procedure AddEcoParticipationLines(var SalesLine: Record "Sales Line")
    var
        EcoItemLink: Record "EcoParticipation Item Link";
        NewLine: Record "Sales Line";
        NextLineNo: Integer;
        SalesHeader: Record "Sales Header"; // 🆕 Pour mise à jour du total
    begin
        EcoItemLink.SetRange("Item No.", SalesLine."No.");

        if EcoItemLink.FindSet() then begin
            NextLineNo := SalesLine."Line No.";

            repeat
                // 🆕 Création d’une ligne d’éco-participation
                NewLine.Init();
                NewLine."Allow Line Disc." := false; // Pas de remise
                NewLine."Document Type" := SalesLine."Document Type";
                NewLine."Document No." := SalesLine."Document No.";
                NextLineNo += 10000;
                NewLine."Line No." := NextLineNo;
                NewLine.Type := NewLine.Type::"G/L Account";
                NewLine."No." := EcoItemLink."EcoParticipation Code";
                NewLine.Quantity := SalesLine.Quantity;
                NewLine."Unit of Measure Code" := SalesLine."Unit of Measure Code";
                NewLine."Blocked" := true;
                NewLine."VAT Prod. Posting Group" := SalesLine."VAT Prod. Posting Group";

                // 💾 Insertion de la ligne dans le document
                NewLine.Insert();
            until EcoItemLink.Next() = 0;

            // ✅ Étape C — mise à jour du total EcoParticipation dans le document
            if SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.") then
                UpdateTotalEcoParticipation(SalesHeader);
        end;
    end;

    procedure RemoveEcoParticipationLines(var SalesLine: Record "Sales Line")
    var
        EcoLines: Record "Sales Line";
    begin
        EcoLines.SetRange("Document No.", SalesLine."Document No.");
        EcoLines.SetRange("Document Type", SalesLine."Document Type");
        EcoLines.SetFilter("Blocked", 'TRUE');


        if EcoLines.FindSet() then
            repeat
                EcoLines.Delete();
            until EcoLines.Next() = 0;
    end;

    procedure UpdateTotalEcoParticipation(var SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
        TotalEco: Decimal;
    begin
        TotalEco := 0;
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetFilter("Blocked", 'TRUE');
        if SalesLine.FindSet() then
            repeat
                TotalEco += SalesLine."Line Amount";
            until SalesLine.Next() = 0;

        SalesHeader."Total Eco-Participation" := TotalEco;
        SalesHeader.Modify();
    end;
}

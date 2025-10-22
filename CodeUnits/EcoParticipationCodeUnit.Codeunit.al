codeunit 50234 "EcoParticipation Mgt"
{
    procedure AddEcoParticipationLines(var SalesLine: Record "Sales Line")
    var
        EcoParticipationItemLink: Record "EcoParticipation Item Link";
        NewSalesLine: Record "Sales Line";
        NextLineNo: Integer;
        SalesHeader: Record "Sales Header";
    begin
        EcoParticipationItemLink.SetRange("Item No.", SalesLine."No.");
        if EcoParticipationItemLink.FindSet() then begin
            NextLineNo := SalesLine."Line No.";

            repeat
                // Création d’une ligne d’éco-participation
                Clear(NewSalesLine);
                NewSalesLine.Init();
                NewSalesLine := SalesLine; // on copie le contexte du document
                NextLineNo += 10000;
                NewSalesLine."Line No." := NextLineNo;
                NewSalesLine.Type := NewSalesLine.Type::"G/L Account";
                NewSalesLine."No." := EcoParticipationItemLink."EcoParticipation Code";
                NewSalesLine.Quantity := SalesLine.Quantity;
                NewSalesLine."Allow Line Disc." := false; // exclu des remises
                NewSalesLine."Blocked" := true; // grisé / verrouillé
                NewSalesLine."VAT Prod. Posting Group" := SalesLine."VAT Prod. Posting Group";
                NewSalesLine.Insert();

            until EcoParticipationItemLink.Next() = 0;

            // Mise à jour du total
            if SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.") then
                UpdateTotalEcoParticipation(SalesHeader);
        end;
    end;


    procedure RemoveEcoParticipationLines(var SalesLine: Record "Sales Line")
    var
        xSalesLine: Record "Sales Line";
    begin
        xSalesLine.SetRange("Document No.", SalesLine."Document No.");
        xSalesLine.SetRange("Document Type", SalesLine."Document Type");
        xSalesLine.SetFilter("Blocked", 'TRUE');
        if xSalesLine.FindSet() then
            repeat
                xSalesLine.Delete();
            until xSalesLine.Next() = 0;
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

    procedure UpdateEcoParticipationCode(var EcoParticipationLineLink: Record "EcoParticipation Line Link")
    var
        EcoParticipationItemLink: Record "EcoParticipation Item Link";
        EcoParticipationRates: Record "EcoParticipation Rates";
    begin
        EcoParticipationItemLink.SetRange("Item No.", EcoParticipationLineLink."Item No.");

        if EcoParticipationItemLink.FindFirst() then begin
            EcoParticipationLineLink."EcoParticipation Code" := EcoParticipationItemLink."EcoParticipation Code";
            ///////////////////////////////////// // EcoParticipationLineLink.Validate("EcoParticipation Code", EcoParticipationItemLink."EcoParticipation Code");
            EcoParticipationLineLink."Coefficient" := EcoParticipationItemLink."Unit Coefficient";

            EcoParticipationRates.SetRange("EcoParticipation Code", EcoParticipationLineLink."EcoParticipation Code");

            if EcoParticipationRates.FindLast() then
                EcoParticipationLineLink."Unit Price" := EcoParticipationRates."Unit Price Excl. VAT"
            else
                EcoParticipationLineLink."Unit Price" := 0;
        end else begin
            EcoParticipationLineLink."EcoParticipation Code" := '';
            EcoParticipationLineLink."Coefficient" := 0;
        end;

    end;

    procedure UpdateEcoParticipationAmount(var EcoParticipationLineLink: Record "EcoParticipation Line Link")
    var
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        QtyPerUnit: Decimal;
    begin
        ItemUnitOfMeasure.SetRange("Item No.", EcoParticipationLineLink."Item No.");
        ItemUnitOfMeasure.SetRange(Code, EcoParticipationLineLink."Unit of Measure Code");

        if ItemUnitOfMeasure.FindFirst() then
            QtyPerUnit := EcoParticipationLineLink.Quantity * ItemUnitOfMeasure."Qty. per Unit of Measure"

        else
            QtyPerUnit := EcoParticipationLineLink.Quantity;

        EcoParticipationLineLink."Amount Excl. VAT" := EcoParticipationLineLink.Coefficient * EcoParticipationLineLink."Unit Price" * QtyPerUnit;
    end;

    procedure CreateEcoParticipationLines(var DocumentLine: Record "EcoParticipation Line Link")
    var
        EcoParticipationItemLink: Record "EcoParticipation Item Link";
        EcoParticipationRates: Record "EcoParticipation Rates";
        EcoParticipationLineLink: Record "EcoParticipation Line Link";
        NextLineNo: Integer;
    begin
        EcoParticipationItemLink.SetRange("Item No.", DocumentLine."Item No.");

        if EcoParticipationItemLink.FindSet() then begin
            NextLineNo := DocumentLine."Line No.";

            repeat
                EcoParticipationLineLink.Init();
                EcoParticipationLineLink."Document Type" := DocumentLine."Document Type";
                EcoParticipationLineLink."Document No." := DocumentLine."Document No.";
                NextLineNo += 10000;
                EcoParticipationLineLink."Line No." := NextLineNo;
                EcoParticipationLineLink.Insert();
                EcoParticipationLineLink."Item No." := DocumentLine."Item No.";
                EcoParticipationLineLink.Quantity := DocumentLine.Quantity;
                EcoParticipationLineLink."Unit of Measure Code" := DocumentLine."Unit of Measure Code";
                ///////////////////////////////////////EcoParticipationLineLink.Validate(Quantity,);
                EcoParticipationLineLink."EcoParticipation Code" := EcoParticipationItemLink."EcoParticipation Code";
                EcoParticipationLineLink.Coefficient := EcoParticipationItemLink."Unit Coefficient";

                // Récupérer le groupe compta. produit depuis la table 6
                EcoParticipationLineLink."Product Posting Group Code" := EcoParticipationItemLink."Product Posting Group Code";

                EcoParticipationRates.SetRange("EcoParticipation Code", EcoParticipationLineLink."EcoParticipation Code");
                if EcoParticipationRates.FindLast() then
                    EcoParticipationLineLink."Unit Price" := EcoParticipationRates."Unit Price Excl. VAT"
                else
                    EcoParticipationLineLink."Unit Price" := 0;

                UpdateEcoParticipationAmount(EcoParticipationLineLink);

                EcoParticipationLineLink.Insert(true);//////// truuuuuuueeeeeeee
                                                      //EcoParticipationLineLink.Modify(true);//////// truuuuuuueeeeeeee


            until EcoParticipationItemLink.Next() = 0;
        end;
    end;


}

